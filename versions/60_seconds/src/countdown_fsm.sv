
module countdown_fsm #(
    parameter logic [5:0] START_VALUE = 6'd60,
    parameter TICK_CYCLES = 10
)(
    input  logic clk,
    input  logic reset,
    input  logic start,
    input  logic pause,
    input  logic resume,

    output logic [5:0] count,
    output logic alarm
);

    typedef enum logic [1:0] {
        IDLE,
        RUNNING,
        PAUSED,
        FINISHED
    } state_t;

    state_t state, next_state;

    logic [31:0] divider_count;

    wire tick = (divider_count == TICK_CYCLES - 1);

    // Menentukan perpindahan state
    always_comb begin
        next_state = state;

        case (state)
            IDLE:
                if (start)
                    next_state = RUNNING;

            RUNNING:
                if (count == 0)
                    next_state = FINISHED;
                else if (pause)
                    next_state = PAUSED;

            PAUSED:
                if (resume)
                    next_state = RUNNING;

            FINISHED:
                next_state = FINISHED;

            default:
                next_state = IDLE;
        endcase
    end

    // Menyimpan state dan menghitung mundur
    always_ff @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            count <= START_VALUE;
            divider_count <= 0;
        end
        else begin
            state <= next_state;

            if (state == RUNNING) begin
                if (tick) begin
                    divider_count <= 0;

                    if (count > 0)
                        count <= count - 1'b1;
                end
                else begin
                    divider_count <= divider_count + 1;
                end
            end
            else begin
                divider_count <= 0;
            end
        end
    end

    // Alarm aktif ketika timer selesai
    always_comb begin
        alarm = (state == FINISHED);
    end

endmodule
