import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


SEED = 0xA5

def lfsr_next(flip):

    #reference model in python

    feedback = ((flip >> 7)^(flip >> 5)^(flip >> 4)^(flip >> 3)) & 1 
    return ((flip << 1) & 0xFF) |feedback


async def start(dut):

    #start the clock, apply reset and release it
    cocotb.start_soon(Clock(dut.clk,10, unit = "ns").start())
    dut.step.value=0
    dut.rst_n.value=0
    await FallingEdge(dut.clk)
    