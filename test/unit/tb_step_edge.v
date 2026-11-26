`timescale 1ns/1ps
module tb_step_edge;
    reg clk = 0, rst_n = 0, step_in = 0;   // reg: things we drive
    wire step_pulse;                       // wire: things we watch
    integer pulses = 0;

    step_edge dut (.clk(clk), .rst_n(rst_n),
                   .step_in(step_in), .step_pulse(step_pulse));

    always #5 clk = ~clk;                  // flips every 5 ns: 100 MHz clock

    always @(posedge clk)                  // count pulses seen
        if (step_pulse) pulses <= pulses + 1;

    // hold the button high for n clocks, then release.
    // The #3 offsets make the input asynchronous to the clock.
    task press(input integer n);
        begin
            #3 step_in = 1;
            repeat (n) @(posedge clk);
            #3 step_in = 0;
            repeat (6) @(posedge clk);     // let the chain drain
        end
    endtask

    initial begin
        $dumpfile("step.vcd");             // waveform file for GTKWave
        $dumpvars(0, tb_step_edge);

        repeat (3) @(posedge clk);
        rst_n = 1;                         // release reset
        repeat (3) @(posedge clk);

        press(1);                          // shortest press
        press(20);                         // long press: must still be ONE pulse
        press(3);

        if (pulses == 3) $display("PASS: 3 presses -> %0d pulses", pulses);
        else             $display("FAIL: expected 3 pulses, got %0d", pulses);
        $finish;
    end
endmodule