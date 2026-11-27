`default_nettype none

//input is 4bits token and coin
//16 rows
// output is 3 bits

module transition_table(
    input wire [2:0] token,
    input wire coin,
    output reg [2:0] next
);

    //index = token *2 +coin
    always @(*)begin
        
        case ({token,coin})
            4'
            default: 
        endcase

    end

endmodule