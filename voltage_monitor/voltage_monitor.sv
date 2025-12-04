module voltage_monitor #(
    parameter DEBOUNCE_CYCLES = 4; // Max number of consecutive violations (clock cycle)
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








endmodule