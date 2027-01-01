package fifo_txn_pkg;

    class fifo_txn;

        rand bit          wr_en;
        rand bit          rd_en;
        rand logic [31:0] din;

        function new(
            input bit          wr_en = 1'b0,
            input bit          rd_en = 1'b0,
            input logic [31:0]  din   = '0
        );
            this.wr_en = wr_en;
            this.rd_en = rd_en;
            this.din   = din;
        endfunction

    endclass

endpackage
