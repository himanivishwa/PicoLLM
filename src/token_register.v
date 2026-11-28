`default_nettype none

// 3flip flops with reset to zero and enable
// if 'step', copy 'next', otherwise keep
// when step = 0 hold, when step = 1 load new value
//3, 2:1 mux with next[i] as the 1st input and Q from the flipflop as the 0th input


module token_register(
    input wire clk,
    input wire rst_n,

    input wire step, //step will be connected to the top input
    input wire [2:0] next,  //next comes from transition table

    output reg [2:0] token  //token will go into transistion table
);
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) token <= 3'd0;  //start condition
        else if (step) token <= next;  // put next into token
    end

endmodule
