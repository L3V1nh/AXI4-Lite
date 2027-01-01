package fifo_model_pkg;

    class fifo_model;

        localparam int WIDTH = 32;
        localparam int DEPTH = 8;

        // Independent golden storage
        logic [WIDTH-1:0] model_q[$];

        // Last successfully read value
        logic [WIDTH-1:0] expected_dout;

        // Reset the reference model
        function void reset();
            model_q.delete();
            expected_dout = '0;
        endfunction


        // Process one FIFO clock cycle
        function void step(
            input  bit                  wr_en,
            input  bit                  rd_en,
            input  logic [WIDTH-1:0]    din,

            output bit                  wr_accepted,
            output bit                  rd_accepted,
            output logic [WIDTH-1:0]    exp_dout,
            output bit                  exp_full,
            output bit                  exp_empty
        );

            // Determine acceptance from PREVIOUS occupancy
            wr_accepted = wr_en && (model_q.size() < DEPTH);
            rd_accepted = rd_en && (model_q.size() > 0);

            // Process read first: retrieve the oldest entry
            if (rd_accepted) begin
                expected_dout = model_q.pop_front();
            end

            // Process write: append newest entry
            if (wr_accepted) begin
                model_q.push_back(din);
            end

            // Predict the resulting state
            exp_dout  = expected_dout;
            exp_full  = (model_q.size() == DEPTH);
            exp_empty = (model_q.size() == 0);

        endfunction

    endclass

endpackage
