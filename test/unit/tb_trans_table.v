`timescale 1ns/1ps

module tb_transition_table;
    reg [2:0] token;
    reg coin;
    wire [2:0] next;

    reg [2:0] expected[0:15]; //a 16 element memory array where each slot stores a 3-bit value
    integer i;
    integer errors = 0;

    transition_table dut (.token(token),.coin(coin),.next(next)); //dot is the port name inside trans table, and the parentheses hold the testbench signal

    initial begin
        $dumpfile("trans_table.vcd");
        $dumpvars(0,tb_transition_table);
        
        expected[0] = 1;
        expected[1] = 2;
        expected[2] = 3;
        expected[3] = 4;
        expected[4] = 3;
        expected[5] = 4;
        expected[6] = 5;
        expected[7] = 7;
        expected[8] = 5;
        expected[9] = 7;
        expected[10] = 0;
        expected[11] = 6;
        expected[12] = 7;
        expected[13] = 0;
        expected[14] = 0;
        expected[15] = 0;

        for(i=0; i<16; i=i+1)begin
            
            token = i/2;
            coin = i%2;
            #1; //wait for 1ns

            if (next !== expected[i]) begin

                $display("FAILED token= %0d coin= %0d:got %0d want %0d",token, coin, next,expected[i]);
                errors = errors +1;
                
            end

            if (errors == 0) begin
                $display("PASS!!!!!!");
            end

            else $display("FAILED ERRORS = %0d",errors);
            $finish;

        end

    end



endmodule