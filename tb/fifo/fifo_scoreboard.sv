package fifo_scoreboard_pkg;

    import fifo_model_pkg::*;
    import fifo_checker_pkg::*;

    class fifo_scoreboard;

        virtual fifo_if vif;
        fifo_model model;
        fifo_checker checks;

        logic [31:0] expected_dout;
        bit expected_full;
        bit expected_empty;

        function new(virtual fifo_if vif);
            this.vif = vif;
            model = new();
            checks = new();
            expected_dout = '0;
            expected_full = 1'b0;
            expected_empty = 1'b1;
        endfunction

        task automatic run();
            bit wr_accepted;
            bit rd_accepted;

            forever begin
                @(posedge vif.clk);

                if (!vif.rst_n) begin
                    model.reset();
                    expected_dout = '0;
                    expected_full = 1'b0;
                    expected_empty = 1'b1;
                end else begin
                    checks.check(
                        expected_dout,
                        expected_full,
                        expected_empty,
                        vif.dout,
                        vif.full,
                        vif.empty
                    );

                    model.step(
                        vif.wr_en,
                        vif.rd_en,
                        vif.din,
                        wr_accepted,
                        rd_accepted,
                        expected_dout,
                        expected_full,
                        expected_empty
                    );
                end
            end
        endtask

    endclass

endpackage
