
`timescale 1ns/1ps

module countdown_tb;

    logic clk;
    logic reset;
    logic start;
    logic [3:0] count;

    countdown dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .count(count)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("countdown.vcd");
        $dumpvars(0, countdown_tb);

        clk = 0;
        reset = 1;
        start = 0;

        @(posedge clk);
        #1;

        if (count != 10)
            $fatal(1, "FAIL: Reset gagal");

        reset = 0;
        start = 1;

        repeat (3) @(posedge clk);
        #1;

        if (count != 7)
            $fatal(1, "FAIL: Countdown gagal");

        start = 0;
        @(posedge clk);
        #1;

        if (count != 7)
            $fatal(1, "FAIL: Count berubah");

        $display("PASS: Semua pengujian berhasil!");
        $finish;
    end

endmodule
