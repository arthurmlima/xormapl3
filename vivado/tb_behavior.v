`timescale 1ns/1ps

`ifndef XORMAP_K
`define XORMAP_K 64
`endif
`ifndef DUT_TOP
`define DUT_TOP Ben_xormap_64_chi3
`endif

module tb_behavior;
  localparam integer K = `XORMAP_K;
  reg clk = 1'b0;
  reg rst = 1'b1;
  reg load = 1'b0;
  reg en = 1'b0;
  reg [K-1:0] a = {K{1'b0}};
  wire [K-1:0] s;
  reg [K-1:0] vector_input;
  reg [K-1:0] vector_expected;
  reg [K-1:0] vector_expected_next;
  reg [1023:0] vector_path;
  integer vector_fd;
  integer scan_count;
  integer checked = 0;

  `DUT_TOP dut (
    .clk(clk), .rst(rst), .load(load), .en(en), .a(a), .s(s)
  );

  always #5 clk = ~clk;

  initial begin
    if (!$value$plusargs("VECTORS=%s",vector_path))
      vector_path = "vectors.txt";
    vector_fd = $fopen(vector_path,"r");
    if (vector_fd == 0) $fatal(1,"Cannot open vector file");

    repeat (3) @(negedge clk);
    rst = 1'b0;

    while (!$feof(vector_fd)) begin
`ifdef XORMAP_FILTER
      scan_count = $fscanf(vector_fd,"%h %h %h\n",vector_input,
                           vector_expected,vector_expected_next);
`else
      scan_count = $fscanf(vector_fd,"%h %h\n",vector_input,vector_expected);
`endif
      if (scan_count >= 2) begin
        @(negedge clk);
        a = vector_input;
        load = 1'b1;
        en = 1'b0;
        @(posedge clk); #1;
`ifndef XORMAP_FILTER
        if (s !== vector_input)
          $fatal(1,"load mismatch vector %0d: got %h expected %h",checked,s,vector_input);
`endif

        @(negedge clk);
        load = 1'b0;
        en = 1'b1;
        @(posedge clk); #1;
        if (s !== vector_expected)
          $fatal(1,"step mismatch vector %0d: got %h expected %h",checked,s,vector_expected);
`ifdef XORMAP_FILTER
        @(negedge clk);
        @(posedge clk); #1;
        if (s !== vector_expected_next)
          $fatal(1,"second step mismatch vector %0d: got %h expected %h",
                 checked,s,vector_expected_next);
`endif
        checked = checked+1;
      end
    end

    $fclose(vector_fd);
`ifdef XORMAP_FILTER
    $display("PASS: checked %0d load/filter/two-step vectors",checked);
`else
    $display("PASS: checked %0d one-step vectors",checked);
`endif
    $finish;
  end
endmodule
