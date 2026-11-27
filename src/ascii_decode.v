`default_nettype none

//lookup table for ascii 

module ascii_decoder (
    input wire[2:0] token,
    output reg [7:0] ascii
);
    always @(*) begin
        case (token)
            3'd0: ascii = 8'h00;
            3'd1: ascii = 8'h00;
            3'd2: ascii = 8'h00;
            3'd3: ascii = 8'h00;  //hex value tbd
            3'd4: ascii = 8'h00;
            3'd5: ascii = 8'h00;
            3'd6: ascii = 8'h00;
            
            default: 3'd6: ascii = 8'h00;
        endcase
    end
    
endmodule