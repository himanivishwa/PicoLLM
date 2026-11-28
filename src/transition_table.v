`default_nettype none

//take in the current word number and the coin, output the next word
//input is 4bits token and coin
//16 rows
// output is 3 bits

//this is what decides the grammar

module transition_table(
    input wire [2:0] token,
    input wire coin,
    output reg [2:0] next
);

    //index = token *2 +coin
    always @(*)begin
        
        //3'd0 =THE , 3'd1 =CAT , 3'd2 =DOG ,3'd3 =SAT ,3'd4 =RAN , 3'd5 =ON , 3'd6 =MAT ,3'd7 = . 

        case ({token,coin})
            4'b000_0: next = 3'd1;  //if the input equals the left side, then do the right side
            4'b000_1: next = 3'd2;  // token: 000,coin: 1
            4'b001_0: next = 3'd3;
            4'b001_1: next = 3'd4;
            4'b010_0: next = 3'd3;
            4'b010_1: next = 3'd4;
            4'b011_0: next = 3'd5;
            4'b011_1: next = 3'd7;
            4'b100_0: next = 3'd5;
            4'b100_1: next = 3'd7;
            4'b101_0: next = 3'd0;
            4'b101_1: next = 3'd6;
            4'b110_0: next = 3'd7;
            4'b110_1: next = 3'd0;
            4'b111_0: next = 3'd0;
            4'b111_1: next = 3'd0;

            default: next = 3'd0;
        endcase

    end

endmodule
