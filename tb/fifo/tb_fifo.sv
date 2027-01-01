module tb_fifo;

    import fifo_txn_pkg::*;
    import fifo_driver_pkg::*;
    import fifo_scoreboard_pkg::*;

    logic clk = 1'b0;

    fifo_if bus(clk);

    sync_fifo dut (
        .clk(bus.clk),
        .rst_n(bus.rst_n),
        .wr_en(bus.wr_en),
        .rd_en(bus.rd_en),
        .din(bus.din),
        .dout(bus.dout),
        .full(bus.full),
        .empty(bus.empty)
    );

    fifo_driver driver;
    fifo_scoreboard scoreboard;

    always #5 clk = ~clk;

    task automatic send(
        input bit wr_en,
        input bit rd_en,
        input logic [31:0] data
    );
        fifo_txn txn;

        txn = new(wr_en, rd_en, data);
        driver.drive(txn);
    endtask

    task automatic run_directed_tests();
        for (int unsigned i = 0; i < 8; i++)
            send(1'b1, 1'b0, 32'h1000_0000 + i);

        send(1'b1, 1'b0, 32'hdead_beef);
        send(1'b1, 1'b1, 32'hfeed_face);

        for (int unsigned i = 0; i < 7; i++)
            send(1'b0, 1'b1, '0);
        send(1'b0, 1'b1, '0);

        send(1'b1, 1'b1, 32'hcafe_0001);
        send(1'b0, 1'b1, '0);

        for (int unsigned i = 0; i < 5; i++)
            send(1'b1, 1'b0, 32'h2000_0000 + i);
        for (int unsigned i = 0; i < 3; i++)
            send(1'b1, 1'b1, 32'h3000_0000 + i);
        for (int unsigned i = 0; i < 5; i++)
            send(1'b0, 1'b1, '0);
    endtask

    task automatic run_random_tests(input int unsigned transaction_count);
        fifo_txn txn;

        for (int unsigned i = 0; i < transaction_count; i++) begin
            txn = new();
            if (!txn.randomize())
                $fatal(1, "FIFO transaction randomization failed");
            driver.drive(txn);
        end
    endtask

    initial begin
        $dumpfile("build/fifo.vcd");
        $dumpvars(0, tb_fifo);

        bus.rst_n = 1'b0;
        bus.wr_en = 1'b0;
        bus.rd_en = 1'b0;
        bus.din = '0;

        driver = new(bus);
        scoreboard = new(bus);

        fork
            scoreboard.run();
        join_none

        driver.reset();
        run_directed_tests();
        run_random_tests(1000);

        driver.idle();
        driver.idle();
        @(negedge clk);

        if (scoreboard.checks.errors != 0)
            $fatal(1, "FIFO test failed with %0d scoreboard errors",
                   scoreboard.checks.errors);

        $display("FIFO directed and randomized tests passed");
        $finish;
    end

endmodule
