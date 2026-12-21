// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module testbench;

    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    integer pass_count;
    integer fail_count;

    synchronous_fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin

        $dumpfile("fifo_wave.vcd");
        $dumpvars(0, testbench);

        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        pass_count = 0;
        fail_count = 0;

        #10;
        rst = 0;

        // Write data into FIFO

        repeat (5) begin
            @(negedge clk);
            wr_en = 1;
            data_in = data_in + 8'd10;
        end

        @(negedge clk);
        wr_en = 0;

        // Read data from FIFO

        repeat (5) begin
            @(negedge clk);
            rd_en = 1;
            @(posedge clk);
            #1;

            if (data_out == ((pass_count + 1) * 10)) begin
                $display("PASS: Read Data = %0d", data_out);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: Read Data = %0d", data_out);
                fail_count = fail_count + 1;
            end
        end

        @(negedge clk);
        rd_en = 0;

        #10;

        $display("--------------------------------");
        $display("FIFO TEST SUMMARY");
        $display("PASS COUNT = %0d", pass_count);
        $display("FAIL COUNT = %0d", fail_count);
        $display("--------------------------------");

        $finish;

    end

endmodule