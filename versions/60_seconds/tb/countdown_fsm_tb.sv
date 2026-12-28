
`timescale 1ns/1ps

module countdown_fsm_tb;

    logic clk;
    logic reset, start, pause, resume;
    logic [5:0] count;
    logic alarm;

    integer file;
    integer status;
    integer r, s, p, re;
    integer expected_state, expected_count, expected_alarm;
    integer cycle;
    integer state_coverage [0:3];
    integer transition_coverage [0:3][0:3];
    integer previous_state;
    integer current_state;
    integer i, j;

    countdown_fsm #(
        .START_VALUE(6'd60),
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
        clk = 0;
        cycle = 0;
        previous_state = -1;

        reset = 0;
        start = 0;
        pause = 0;
        resume = 0;

        for (i = 0; i < 4; i = i + 1) begin
            state_coverage[i] = 0;

            for (j = 0; j < 4; j = j + 1) begin
                transition_coverage[i][j] = 0;
            end
        end

        $dumpfile("countdown_compare.vcd");
        $dumpvars(0, countdown_fsm_tb);

        file = $fopen("tb/golden_expected.txt", "r");

        if (file == 0)
            $fatal(1, "FAIL: File Golden Model tidak ditemukan");

        while (!$feof(file)) begin
            status = $fscanf(file, "%d %d %d %d %d %d %d\n",
                r, s, p, re,
                expected_state, expected_count, expected_alarm);

            if (status == 7) begin
                @(negedge clk);

                reset = r;
                start = s;
                pause = p;
                resume = re;

                @(posedge clk);
                #1;

                if (dut.state !== expected_state ||
                    count !== expected_count ||
                    alarm !== expected_alarm) begin

                    $display("FAIL pada siklus %0d", cycle);
                    $display("State aktual: %0d, harapan: %0d",
                        dut.state, expected_state);
                    $display("Count aktual: %0d, harapan: %0d",
                        count, expected_count);
                    $display("Alarm aktual: %0d, harapan: %0d",
                        alarm, expected_alarm);

                    $fatal(1, "Pengujian gagal");
                end

                current_state = dut.state;

                state_coverage[current_state] =
                    state_coverage[current_state] + 1;

                if (previous_state != -1) begin
                    transition_coverage[previous_state][current_state] =
                        transition_coverage[previous_state][current_state] + 1;
                end

                previous_state = current_state;

                $display("PASS siklus %0d", cycle);
                cycle = cycle + 1;
            end
        end

        $fclose(file);

        $display("===== FSM STATE COVERAGE =====");

        $display("IDLE     : %0d", state_coverage[0]);
        $display("RUNNING  : %0d", state_coverage[1]);
        $display("PAUSED   : %0d", state_coverage[2]);
        $display("FINISHED : %0d", state_coverage[3]);

        $display("===== FSM TRANSITION COVERAGE =====");

        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                if (transition_coverage[i][j] > 0)
                    $display("State %0d -> State %0d : %0d",
                        i, j, transition_coverage[i][j]);
            end
        end

        $display("SEMUA PENGUJIAN BERHASIL!");
        $finish;
    end

endmodule
