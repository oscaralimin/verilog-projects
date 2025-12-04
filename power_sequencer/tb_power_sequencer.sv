module tb_power_sequencer ();

logic clk;
logic rst_n;
logic seq_enable;
logic [3:0] rail_pgood;

logic [3:0] rail_enable;
logic seq_done;
logic seq_error;

power_sequencer dut (
    .clk(clk),
    .rst_n(rst_n),
    .seq_enable(seq_enable),
    .rail_pgood(rail_pgood),
    .rail_enable(rail_enable),
    .seq_done(seq_done),
    .seq_error(seq_error)
);

initial begin
    $dumpfile("power_sequencer.vcd");
    $dumpvars(0, tb_power_sequencer);
end

initial begin
    clk = 0;
    forever begin
        #5 clk = ~clk;
    end
end

initial begin
    //1. initialise inputs
    rst_n = 0;
    seq_enable = 0;
    rail_pgood = 4'b0000;
    $display("Initialise");

    //2. release reset
    #20;
    rst_n = 1;
    $display("Reset released");

    //3. start
    #10;
    seq_enable = 1;
    $display("Start sequence");
    #10;
    seq_enable = 0;

    //4. simulate pgood
    $display("Enabling rails");
    #20;
    rail_pgood[0] = 1; //rail 0
    $display("Rail 0 is on");
    #20;
    rail_pgood[1] = 1; //rail 1
    $display("Rail 1 is on");
    #20;
    rail_pgood[2] = 1; //rail 2
    $display("Rail 2 is on");
    #20;
    rail_pgood[3] = 1; //rail 3
    $display("Rail 3 is on");
    #20;
    if (seq_done)
        $display("Sequence done");

    //5. finish
    #100;
    $display("Finishing");
    $finish;
    

end

endmodule