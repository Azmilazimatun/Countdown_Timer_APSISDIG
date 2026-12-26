
`timescale 1ns/1ps

module countdown_fsm_tb;

    logic clk;
    logic reset;
    logic start;
    logic pause;
    logic resume;

    logic [3:0] count;
    logic alarm;

    countdown_fsm #(
        .START_VALUE(3),
        .TICK_CYCLES(2)
    ) dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .pause(pause),
        .resume(resume),
        .count(count),
        .alarm(alarm)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("countdown_fsm.vcd");
        $dumpvars(0, countdown_fsm_tb);

        clk = 0;
        reset = 1;
        start = 0;
        pause = 0;
        resume = 0;

        repeat (2) @(posedge clk);
        #1;

        if (count != 3 || dut.state != dut.IDLE)
            $fatal(1, "FAIL: Reset");

        $display("PASS: IDLE");

        reset = 0;
        start = 1;

        @(posedge clk);
        #1;
        start = 0;

        repeat (2) @(posedge clk);
        #1;

        if (dut.state != dut.RUNNING || count != 2)
            $fatal(1, "FAIL: RUNNING");

        $display("PASS: RUNNING");

        @(negedge clk);
        pause = 1;

        @(posedge clk);
        #1;
        pause = 0;

        if (dut.state != dut.PAUSED)
            $fatal(1, "FAIL: PAUSED");

        $display("PASS: PAUSED");

        @(negedge clk);
        resume = 1;

        @(posedge clk);
        #1;
        resume = 0;

        if (dut.state != dut.RUNNING)
            $fatal(1, "FAIL: RESUME");

        $display("PASS: RESUME");

        repeat (4) @(posedge clk);
@(posedge clk);
#1;

if (dut.state != dut.FINISHED || alarm != 1)
    $fatal(1, "FAIL: ALARM");

        $display("PASS: FINISHED dan ALARM");

        $display("SEMUA PENGUJIAN BERHASIL!");
        $finish;
    end

endmodule
