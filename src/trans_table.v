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
        
        case ({token,coin})
            4'd0: next = 3'd1;  //if the input equals the left side, then do the right side
            4'd1: next = 3'd2;
            4'd2: next = 3'd3;
            4'd3: next = 3'd4;
            4'd4: next = 3'd3;
            4'd5: next = 3'd4;
            4'd6: next = 3'd5;
            4'd7: next = 3'd7;
            4'd8: next = 3'd5;
            4'd9: next = 3'd7;
            4'd10: next = 3'd0;
            4'd11: next = 3'd6;
            4'd12: next = 3'd7;
            4'd13: next = 3'd0;
            4'd14: next = 3'd0;
            4'd15: next = 3'd0;

            default: next = 3'd0;
        endcase

    end

endmodule