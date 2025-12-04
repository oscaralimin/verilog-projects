module power_sequencer (
    input logic clk,
    input logic rst_n,
    input logic seq_enable,
    input logic [3:0] rail_pgood,

    output logic [3:0] rail_enable,
    output logic seq_done,
    output logic seq_error
);

typedef enum logic [2:0] { 
    IDLE,
    POWER_UP,
    WAIT_PGOOD,
    ERROR,
    DONE
} state_t;

state_t state, next_state;

logic [1:0] rail_index;

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        state <= IDLE;
    else
        state <= next_state;    
end

always_comb begin
    case (state)
        IDLE:
            if (seq_enable)
                next_state = POWER_UP;
            else
                next_state = IDLE;
        POWER_UP: 
            next_state = WAIT_PGOOD;
        WAIT_PGOOD:
            if (rail_pgood[rail_index])
                if (rail_index == 3)
                    next_state = DONE;
                else
                    next_state = POWER_UP;
            else
                next_state = WAIT_PGOOD;
        ERROR:
            next_state = ERROR;
        DONE:
            next_state = DONE;
        default:
            next_state = IDLE;
    endcase
end

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        rail_index <= 0;
    else if (state == IDLE)
        rail_index <= 0;
    else if (state == WAIT_PGOOD && rail_pgood[rail_index] && rail_index != 3)
        rail_index <= rail_index + 1;
end

assign seq_done = (state == DONE);
assign seq_error = (state == ERROR);

always_comb begin
    if (state == IDLE || state == ERROR)
        rail_enable = 4'b0000;
    else begin
        case (rail_index)
            2'd0: rail_enable = 4'b0001;
            2'd1: rail_enable = 4'b0011;
            2'd2: rail_enable = 4'b0111;
            2'd3: rail_enable = 4'b1111;
            default: rail_enable = 4'b0000;
        endcase
    end
end

    
endmodule