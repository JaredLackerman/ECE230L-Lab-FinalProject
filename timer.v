//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] q;          // current state (flip-flop outputs)
    wire [5:0] dec;        // current state - 1 (toggle-pattern down counter)
    wire [5:0] d;          // D inputs of flip-flops

    // Down-counter bit pattern: bit i toggles when all lower bits are 0
    assign dec[0] = ~q[0];
    assign dec[1] = q[1] ^ (~q[0]);
    assign dec[2] = q[2] ^ (~q[0] & ~q[1]);
    assign dec[3] = q[3] ^ (~q[0] & ~q[1] & ~q[2]);
    assign dec[4] = q[4] ^ (~q[0] & ~q[1] & ~q[2] & ~q[3]);
    assign dec[5] = q[5] ^ (~q[0] & ~q[1] & ~q[2] & ~q[3] & ~q[4]);

    // Priority: load > en (run) > hold. At zero the timer stays at zero.
    assign d = load ? load_value : en  ? ((q == 6'd0) ? 6'd0 : dec):q;

    // D flip-flops with asynchronous reset
    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : ff
            dff_ar_t u_dff (.d(d[i]), .clk(clk), .rst(rst), .q(q[i]));
        end
    endgenerate

    assign state = q;

endmodule

// D flip-flop with asynchronous reset
module dff_ar_t(
    input d,
    input clk,
    input rst,
    output reg q
);
    initial q = 1'b0;
    always @(posedge clk, posedge rst) begin
        if (rst) q <= 1'b0;
        else     q <= d;
    end
endmodule
