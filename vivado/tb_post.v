`timescale 1ps/1ps

`ifndef XORMAP_K
`define XORMAP_K 64
`endif
`ifndef PERIOD_PS
`define PERIOD_PS 10000
`endif

module tb_post;
  localparam integer K = `XORMAP_K;
  localparam integer CLOCK_PERIOD_PS = `PERIOD_PS;

  reg clk = 1'b0;
  reg rst = 1'b1;
  reg load = 1'b0;
  reg en = 1'b0;
  reg [K-1:0] a = {K{1'b0}};
  wire [K-1:0] s;
  reg [31:0] seed_word;
  integer bit_index;

  xormap_post dut (
    .clk(clk), .rst(rst), .load(load), .en(en), .a(a), .s(s)
  );

  always #(CLOCK_PERIOD_PS/2) clk = ~clk;

  initial begin
    // Deterministic, width-independent nonzero seed expansion.
    seed_word = 32'h6A09E667;
    for (bit_index = 0; bit_index < K; bit_index = bit_index+1) begin
      seed_word = {seed_word[30:0],
                   seed_word[31] ^ seed_word[21] ^ seed_word[1] ^ seed_word[0]};
      a[bit_index] = seed_word[0];
    end

    // The simulation library asserts global set/reset for the first 100 ns.
    // Twenty 10-ns cycles is deliberately beyond it for the default flow.
    #(20*CLOCK_PERIOD_PS);
    @(negedge clk);
    rst = 1'b0;
    load = 1'b1;
    @(negedge clk);
    load = 1'b0;
    en = 1'b1;
  end
endmodule
