module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0]state
);

    wire [2:0] next;

    dff zero(
        .Default(1'b0),
        .D(next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );

    dff one(
        .Default(1'b0),
        .D(next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );
    
    dff two(
        .Default(1'b0),
        .D(next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );

    //assign z = (((state == 'b010) || (state == 'b100)) ? 'b1 : 'b0);
    assign z = ((~state[2] & state[1]) | (state[2] & ~state[1])) & ~state[0];
    
    assign next[0] = (w | ~state[0] | state[1]) & (~w | ~state[2]) & (w | state[0] | ~state[1]) & (~w | ~state[0] | ~state[1]);
    assign next[1] = (w | state[0] | state[1]) & ~state[2] & (~state[0] | ~state[1]);
    assign next[2] = (w & state[2]) | (w & state[1] & state[0]);

endmodule