package fifo_checker_pkg;

    class fifo_checker;

        int unsigned errors;

        function new();
            errors = 0;
        endfunction

        function void check(
            input logic [31:0] expected_dout,
            input bit          expected_full,
            input bit          expected_empty,
            input logic [31:0] observed_dout,
            input logic        observed_full,
            input logic        observed_empty
        );
            if (observed_dout !== expected_dout) begin
                errors++;
                $error("FIFO dout mismatch: expected 0x%08h, observed 0x%08h",
                       expected_dout, observed_dout);
            end

            if (observed_full !== expected_full) begin
                errors++;
                $error("FIFO full mismatch: expected %b, observed %b",
                       expected_full, observed_full);
            end

            if (observed_empty !== expected_empty) begin
                errors++;
                $error("FIFO empty mismatch: expected %b, observed %b",
                       expected_empty, observed_empty);
            end
        endfunction

    endclass

endpackage
