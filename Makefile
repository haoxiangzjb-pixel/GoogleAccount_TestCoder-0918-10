# Makefile for Traffic Light FSM simulation

# Compile the design and testbench
compile:
	iverilog -o traffic_light_sim traffic_light_fsm.v traffic_light_tb.v

# Run the simulation
simulate: compile
	vvp traffic_light_sim

# Clean generated files
clean:
	rm -f traffic_light_sim

.PHONY: compile simulate clean