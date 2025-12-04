module voltage_monitor #(
    parameter DEBOUNCE_CYCLES = 4 // Max number of consecutive violations (clock cycle)
)

(
    input logic clk,
    input logic rst_n,
    input logic [9:0] voltage_input,
    input logic [9:0] ov_threshold,
    input logic [9:0] uv_threshold,
    input logic enable,

    output logic ok_alert,
    output logic uv_alert,
    output logic ov_alert
);

// Counter for number of violations
logic [2:0] ov_counter;
logic [2:0] uv_counter;

always_ff @(posedge clk or negedge rst_n) begin
    // if reset
    if (!rst_n) begin
        ov_counter <= 0;
        uv_counter <= 0;
    end
    else if (enable) begin
        // for overvoltage
        if (voltage_input > ov_threshold) begin
            if (ov_counter < DEBOUNCE_CYCLES) begin
                ov_counter <= ov_counter + 1;
            end
        end
        else begin
            // if input < ov
            ov_counter <= 0;
        end

        // for undervoltage
        if (voltage_input < uv_threshold) begin
            if (uv_counter < DEBOUNCE_CYCLES) begin
                uv_counter <= uv_counter + 1;
            end
        end
        else begin
            // if input > uv
            uv_counter <= 0;
        end
    end
    else begin
        ov_counter <= 0;
        uv_counter <= 0;
    end
end

assign ov_alert = (ov_counter >= DEBOUNCE_CYCLES);
assign uv_alert = (uv_counter >= DEBOUNCE_CYCLES);
assign ok_alert = (!ov_alert && !uv_alert);

endmodule