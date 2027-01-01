interface fifo_if(input logic clk);
    logic rst_n;
    logic wr_en;
    logic rd_en;
    logic [31:0] din;
    logic [31:0] dout;
    logic full;
    logic empty;

    modport dut (
        input  clk,
        input  rst_n,
        input  wr_en,
        input  rd_en,
        input  din,
        output dout,
        output full,
        output empty
    );

    modport tb (
        input  clk,
        input  dout,
        input  full,
        input  empty,
        output rst_n,
        output wr_en,
        output rd_en,
        output din
    );
endinterface
