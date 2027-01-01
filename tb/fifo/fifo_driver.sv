package fifo_driver_pkg;

    import fifo_txn_pkg::*;

    class fifo_driver;

        virtual fifo_if.tb vif;

        function new(virtual fifo_if.tb vif);
            this.vif = vif;
        endfunction

        task automatic reset();
            @(negedge vif.clk);
            vif.rst_n = 1'b0;
            vif.wr_en = 1'b0;
            vif.rd_en = 1'b0;
            vif.din = '0;

            repeat (2) @(posedge vif.clk);

            @(negedge vif.clk);
            vif.rst_n = 1'b1;
        endtask

        task automatic drive(input fifo_txn txn);
            if (txn == null)
                $fatal(1, "FIFO driver received a null transaction");

            @(negedge vif.clk);
            vif.wr_en = txn.wr_en;
            vif.rd_en = txn.rd_en;
            vif.din = txn.din;

            @(posedge vif.clk);
        endtask

        task automatic idle();
            @(negedge vif.clk);
            vif.wr_en = 1'b0;
            vif.rd_en = 1'b0;
            vif.din = '0;

            @(posedge vif.clk);
        endtask

    endclass

endpackage
