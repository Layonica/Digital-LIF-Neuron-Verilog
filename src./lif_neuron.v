`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.09.2026 14:48:44
// Design Name: 
// Module Name: lif_neuron
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module lif_neuron (
    input  wire       clk,
    input  wire       rst,
    input  wire       input_spike,
    input  wire [7:0] weight,

    output reg        spike_out,
    output reg [7:0]  v_mem
);

    parameter [7:0] THRESHOLD = 8'd100;
    parameter [7:0] LEAK_RATE = 8'd2;

    // 9-bit temporary value to avoid overflow
    reg [8:0] v_sum;

    always @(posedge clk or posedge rst) begin

        if (rst) begin
            v_mem     <= 8'd0;
            spike_out <= 1'b0;
        end

        else begin

            // Default: no spike
            spike_out <= 1'b0;

            // Input spike received
            if (input_spike) begin

                v_sum = v_mem + weight;

                // Threshold check
                if (v_sum >= THRESHOLD) begin

                    // Fire
                    spike_out <= 1'b1;

                    // Reset membrane potential
                    v_mem <= 8'd0;

                end

                else begin

                    // Integrate input
                    v_mem <= v_sum[7:0];

                end
            end

            // No input spike → leakage
            else begin

                if (v_mem > LEAK_RATE)
                    v_mem <= v_mem - LEAK_RATE;

                else
                    v_mem <= 8'd0;

            end
        end
    end

endmodule
