`timescale 1ns/1ps

module tb_token_decode;

    reg clk = 0;
    reg rst_n = 0;
    reg step = 0;

    reg [2:0] next = 3'd5;

    wire [2:0] token;
    wire [7:0] ascii;

    integer i;
    integer errors = 0;

    reg [7:0] letters [0:7];

    token_register tok_reg (.clk(clk), .rst_n(rst_n), .step(step), .next(next), .token(token));
    ascii_decoder  ascii_dec (.token(token), .ascii(ascii));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("token_decode.vcd");
        $dumpvars(0,tb_token_decode);

        letters[0] = "T";
        letters[1] = "C";
        letters[2] = "D";
        letters[3] = "S";
        letters[4] = "R";
        letters[5] = "O";
        letters[6] = "M";
        letters[7] = ".";

        repeat (2) @(negedge clk); //wait for 2 negative edge
        rst_n = 1; //start token register
        @(negedge clk); //wait for 1 neg edge

        if (token!== 3'd0) begin
            $display("FAILED RESET: %0d TOKEN",token);
            errors = errors + 1;
        end

        // CHECK IF THE CIRCUIT HOLDS WHEN STEP IS 0
        repeat(5) @(negedge clk);
        step = 0;
        if(token!== 3'd0) begin
            $display("FAILED HOLD:%0d",token);
            errors = errors+1;
        end

        // CHECK IF STEP LOADS 'NEXT' 
        step = 1;
        @(negedge clk);
        step = 0;

        if (token!== 3'd5) begin
            $display("FAILED LOADING NEXT TOKEN: %0d",token);
            errors = errors + 1;
        end

        //CHECK ALL THE TOKEN VALUES
        for (i = 0; i< 8 ;i = i+1 ) begin

            next = i;
            step = 1;
            @(negedge clk);
            step = 0;

            if (ascii !== letters[i]) begin
                $display("FAILED DECODE TOKEN %0d: got %h want %h",i ,ascii, letters[i]);
                errors = errors +1;
            end

        end

        if (errors == 0) begin
            $display("PASSED TOKEN REG AND ASCII DECODER!!");
        end

        else $display("FAILED %0d errors",errors);
        $finish;
    end



endmodule