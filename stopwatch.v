//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    wire [5:0] q;          // current state (flip-flop outputs)
    wire [5:0] inc;        // current state + 1
    wire [5:0] next_cnt;   // state after wrap check
    wire [5:0] d;          // D inputs of flip-flops

    assign inc = q + 6'd1;
    // Wrap from 59 back to 0
    assign next_cnt = (q == 6'd59) ? 6'd0 : inc;
    // en=1: counter runs, en=0: counter holds current state
    assign d  = en ? next_cnt : q;

    // D flip-flops with asynchronous reset
    genvar i;
    generate
        for (i = 0; i < 6; i = i + 1) begin : ff
            dff_ar u_dff (.d(d[i]), .clk(clk), .rst(rst), .q(q[i]));
        end
    endgenerate

    assign state = q;

endmodule

// D flip-flop with asynchronous reset
module dff_ar(
    input d,
    input clk,
    input rst,
    output reg q
);
    initial q = 1'b0;
    always @(posedge clk, posedge rst) begin
        if (rst) q <= 1'b0;
        else q <= d;
    end
   
endmodule




