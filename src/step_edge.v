`default_nettype none

module step_edge(
    input  wire       clk,
    input  wire       rst_n,     // reset_n - low to reset

    input wire step_in,
    output wire step_pulse

);

    reg[2:0] sync;

    always @(posedge clk or negedge rst_n)begin    //postive edge of clock or when reset goes lows
        if(!rst_n) sync <= 3'b000;                 // when rst is low 
        else sync <= {sync[1:0],step_in};
    end

    assign step_pulse = sync[1] & ~sync[2];

endmodule
