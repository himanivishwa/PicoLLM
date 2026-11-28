`default_nettype none

// lfsr max period (8bits) = 2^8-1 = 255 states
//8 flip flops 7 to 0
//taps at flipflops numbers 7,5,4,3 (all will be xor'ed) and their output connects back to 0

//only moves when step is HIGH 

module lfsr (
    input wire clk,
    input  wire rst_n,     // reset_n - low to reset

    input wire step,

    output wire[7:0] state,
    output wire coin
);

    reg[7:0] flip;                                   //8 flipflops
    wire feedback = flip[7]^flip[5]^flip[4]^flip[3]; //create feedback taps at flipflops and xor them

    always @(posedge clk or negedge rst_n) begin
        
        if(!rst_n) flip <= 8'hA5;                //8 bit 1010_0101 when reset so the starting state is never zero when reset
        else if(step) flip <= {flip[6:0], feedback};  //shift left feedback into 0 bit

    end

    assign state = flip;    //whole 8 bits as the as state
    assign coin = flip[0];  //0th bit as the coin

endmodule
