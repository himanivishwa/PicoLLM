`timescale 1ns/1ps

//check reset value
//check hold
//check first 3 states= A5,4A,95,2A
//full period 255
//states is never zero

module tb_lfsr;

    reg clk = 0, rst_n = 0,step = 0;

    wire [7:0] state;
    wire coin;

    integer i, errors =0;
    reg seen [0:255];
    reg [7:0] expected [0:2];

    //plugging lfsr module into the testbench
    lfsr dut (.clk(clk), .rst_n(rst_n), .step(step), .state(state), .coin(coin));  //dot is the port name inside lfsr, and the parentheses hold the testbench signal

    always #5 clk = ~clk; //wait 5 units(ns), always repeats forever so every 5ns clk flips


    //drive step on negative edge so its stable at rising edge
    task do_step;
        begin
            @(negedge clk) step =1;
            @(negedge clk) step =0;
        end
    endtask

    task do_reset;
        begin
            rst_n = 0; @(negedge clk); @(negedge clk); 
            rst_n = 1; @(negedge clk);
        end
    endtask

    initial begin
        $dumpfile("lfsr.vcd");
        $dumpvars(0,tb_lfsr);
        
        for(i=0; i< 256; i = i+1) begin
            seen[i] = 0;
        end

        expected[0] = 8'h4A;
        expected[1] = 8'h95;
        expected[2] = 8'h2A;

        do_reset;

        //check reset value
        if (state !== 8'hA5) begin
            $display("FAILED RESET %h",state); errors = errors + 1; 
        end
            
        
        //check hold, no step no change
        repeat(10) @(negedge clk);  //wait for 10 negative clock edges

        if (state !== 8'hA5)begin
            $display("FAILED HOLD %h",state); errors = errors + 1; 
        end

        //check first 3 states 4A,95,2A
        for(i=0; i<3; i = i+1)begin
            do_step;

            if(state !== expected[i])begin
                $display("FAIL step %0d: got %h want %h", i + 1, state, expected[i]);
                errors = errors +1;
            end
        end

        // check full period 255, and its value never zero
        do_reset;
        seen[state] = 1;
        for(i=0; i<255; i = i+1)begin
            do_step;

            if (state == 8'h00)begin
                $display("FAILED ZERO AT STEP %0d",i); errors = errors + 1; 
            end
            if (i<254 && seen[state])begin
                $display("FAILED REPEAT AT STEP %0d: %0h",i,state); errors = errors + 1; 
            end

            seen[state] = 1;
        end

        if(state !== 8'hA5)begin
            $display("FAILED NOT BACK TO SEED: %h",state); errors = errors +1;
        end

        if(errors == 0) $display("PASS LFSR");
        else $display("FAILED: %0d ERRORS",errors);

        $finish;
    end
endmodule