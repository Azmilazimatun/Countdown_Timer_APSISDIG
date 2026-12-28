
module countdown_fpga_top (
    input  logic CLOCK_50,
    input  logic KEY_RESET,
    input  logic KEY_START,
    input  logic KEY_PAUSE,
    input  logic KEY_RESUME,

    output logic [5:0] LED_COUNT,
    output logic LED_ALARM
);

    countdown_fsm #(
        .START_VALUE(6'd60),
        .TICK_CYCLES(50000000)
    ) timer_core (
        .clk(CLOCK_50),
        .reset(~KEY_RESET),
        .start(~KEY_START),
        .pause(~KEY_PAUSE),
        .resume(~KEY_RESUME),
        .count(LED_COUNT),
        .alarm(LED_ALARM)
    );

endmodule
