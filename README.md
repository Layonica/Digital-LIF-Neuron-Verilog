# Digital LIF Neuron – Verilog Implementation

## Project Overview
This project presents the design and simulation of a Digital Leaky Integrate-and-Fire (LIF) Neuron using Verilog HDL.

The LIF neuron is a fundamental computational model used in Spiking Neural Networks (SNNs). It integrates incoming input spikes, applies a leakage mechanism, and generates an output spike when the membrane potential reaches a predefined threshold.

## Objectives
- Design a digital LIF neuron using Verilog HDL.
- Implement membrane potential integration and leakage.
- Generate output spikes based on a threshold condition.
- Verify the design using a Verilog testbench.
- Analyse the behavioural simulation waveform.

## Design Specifications
- Membrane potential: 8-bit
- Threshold voltage: 100
- Leak rate: 2
- Input: Input spike and weight
- Output: Spike output and membrane potential

## Working Principle
1. **Integration:** Incoming spikes add their corresponding weights to the membrane potential.
2. **Leakage:** When there is no incoming spike, the membrane potential decreases by the predefined leak rate.
3. **Firing:** When the membrane potential reaches or exceeds the threshold, an output spike is generated.
4. **Reset:** After firing, the membrane potential is reset to zero.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Behavioural Simulation

## Project Files
- `lif_neuron.v` – Main LIF neuron design.
- `tb_lif_neuron.v` – Verilog testbench.
- `LIF.xpr` – Vivado project file.
- `tb_lif_neuron_behav.wcfg` – Simulation waveform configuration.

## Future Scope
- Implementation on FPGA hardware.
- Extension to multiple interconnected LIF neurons.
- Development of more complex Spiking Neural Network architectures.
- ## Simulation Results

The following waveform demonstrates the behavioural simulation of the Digital LIF Neuron.

![LIF Neuron Simulation Waveform](simulation%20waveform.png)

### Waveform Observations

- Integration: Membrane potential increases from 0 to 30, 60 and 90.
- Firing: An output spike is generated when the threshold is reached.
- Reset: Membrane potential returns to zero after firing.
- Leakage: In the absence of input spikes, membrane potential decreases by 2 units per clock cycle until it reaches zero.
