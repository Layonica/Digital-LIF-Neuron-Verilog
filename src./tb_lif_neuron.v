

`timescale 1ns/1ps

module tb_lif_neuron;

    reg clk;
    reg rst;
    reg input_spike;
    reg [7:0] weight;

    wire spike_out;
    wire [7:0] v_mem;

    // Design Under Test
    lif_neuron uut (
        .clk(clk),
        .rst(rst),
        .input_spike(input_spike),
        .weight(weight),
        .spike_out(spike_out),
        .v_mem(v_mem)
    );

    // Clock: 10 ns period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin

        // Initial conditions
        rst = 1'b1;
        input_spike = 1'b0;
        weight = 8'd30;

        // Apply reset
        repeat (2) @(negedge clk);
        rst = 1'b0;

        // =====================================
        // TEST 1: INTEGRATION AND FIRING
        // =====================================

        $display("TEST 1: Integration and Firing");

        // Apply four consecutive input spikes
        input_spike = 1'b1;

        // Keep input HIGH for four clock cycles
        repeat (4) @(negedge clk);

        // Stop input after the fourth spike
        input_spike = 1'b0;

        // Observe firing and reset
        repeat (2) @(posedge clk);

        // =====================================
        // RESET BEFORE TEST 2
        // =====================================

        @(negedge clk);
        rst = 1'b1;
        input_spike = 1'b0;

        repeat (2) @(negedge clk);
        rst = 1'b0;

        // =====================================
        // TEST 2: NO FIRING + LEAKAGE
        // =====================================

        $display("TEST 2: No Firing and Leakage");

        // Apply only ONE input spike
        @(negedge clk);
        input_spike = 1'b1;

        // Wait for the neuron to integrate the spike
        @(negedge clk);

        // Stop all input spikes
        input_spike = 1'b0;

        // Observe leakage until v_mem reaches zero
        repeat (18) @(negedge clk);

        $finish;

    end

    // Monitor all important signals
    initial begin
        $monitor(
            "Time=%0t ns | clk=%b | rst=%b | input=%b | weight=%d | v_mem=%d | spike_out=%b",
            $time,
            clk,
            rst,
            input_spike,
            weight,
            v_mem,
            spike_out
        );
    end

endmodule





