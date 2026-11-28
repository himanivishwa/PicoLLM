# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

WORDS = ["THE","CAT","DOG","SAT","RAN","ON","MAT","."]
LETTERS = [ord(w[0]) for w in WORDS]

#TRAS_TABLE[token] = (next: if coin 0, next: if coin 1)
TRANS_TABLE = {
    0:(1,2), 1:(3,4), 2:(3,4), 3:(5,7), 4:(5,7), 5:(0,6), 6:(7,0), 7:(0,0)
}

class PicoLLM_MODEL:

    #the model in python

    def __init__(self):

        self.lfsr = 0xA5
        self.token = 0

    def step(self):
        coin = self.lfsr & 1
        self.token = TRANS_TABLE[self.token][coin]

        feedback = ((self.lfsr >> 7) ^ (self.lfsr >> 5) ^ (self.lfsr >> 4) ^ (self.lfsr >> 3)) & 1
        self.lfsr = ((self.lfsr << 1) & 0xFF) | feedback
        return coin

async def press_reset(dut):

    dut.ena.value = 1
    dut.rst_n.value = 0

    dut.ui_in.value = 0
    dut.uio_in.value = 0

    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 5)

async def press_step(dut):
    dut.ui_in.value = 1
    await ClockCycles(dut.clk, 4) 
    dut.ui_in.value = 0
    await ClockCycles(dut.clk, 4)

def token_of(dut):
    return int(dut.uio_out.value) & 0b111

@cocotb.test()
async def test_Pico_LLM(dut):
    dut._log.info("Start")

    # Set the clock period to 10 us (100 KHz)
    clock = Clock(dut.clk, 10, unit="ns")
    cocotb.start_soon(clock.start())

    #initilize inputs and apply reset 
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.rst_n.value = 0
    dut.uio_in.value = 0

    await ClockCycles(dut.clk, 2)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 1)

    #reset state
    assert token_of(dut) == 0
    assert int(dut.uo_out.value) == ord("T")

    dut.ui_in.value=1
    await ClockCycles(dut.clk, 40)
    dut.ui_in.value=0
    await ClockCycles(dut.clk, 6) 

    model = PicoLLM_MODEL()
    model.step()

    assert token_of(dut) == model.token

    counts = {0: 0, 1: 0}
    phrase = [WORDS[token_of(dut)]]

    for n in range(1000):
        coin = model.step()
        counts[coin] += 1

        await press_step(dut)

        got = token_of(dut)

        assert got == model.token, f"step {n}: {got}, model {model.token}"
        assert int(dut.uo_out.value)  == LETTERS[got], "ASCII output mismatch"
        phrase.append(WORDS[got])

    dut._log.info(f"coin counts: {counts}")
    dut._log.info(f"generated phrase: " + " ".join(phrase[:50]))
    assert 400 < counts[0] < 600 ,"coins looks biased"
    