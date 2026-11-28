`default_nettype none

//lookup table for ascii 

module ascii_decoder (
    input wire[2:0] token,
    output reg [7:0] ascii
);
    always @(*) begin
        case (token)
            3'd0: ascii = 8'h54;  //T
            3'd1: ascii = 8'h43;  //C
            3'd2: ascii = 8'h44;  //D
            3'd3: ascii = 8'h53;  //S
            3'd4: ascii = 8'h52;  //R
            3'd5: ascii = 8'h4F;  //O
            3'd6: ascii = 8'h4D;  //M
            default: ascii = 8'h2E; //.
        endcase
    end
    
endmodule
