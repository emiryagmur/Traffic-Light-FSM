# Traffic Light Controller FSM

This project is a Traffic Light Controller (Finite State Machine - FSM) circuit designed with SystemVerilog. It controls the traffic at the intersection of street A and street B using the TAORB sensor and a timer.

## Project Files

* **`traffic_light_fsm.sv`**: The main system module. It has the state machine logic and the timer for the yellow lights.
* **`tb_traffic_light_fsm.sv`**: The testbench file. It is used to simulate the system and check if the 5 clock cycle delays and state changes work correctly.

## State Machine (FSM) Logic

The system uses 4 main states to control the traffic:

* **State S0 (A: Green, B: Red)**: The starting state. It waits here until the TAORB sensor is 0 (Street A is empty or a car comes to Street B).
* **State S1 (A: Yellow, B: Red)**: The timer starts. It waits for 5 clock cycles, then goes to S2.
* **State S2 (A: Red, B: Green)**: It waits here until the TAORB sensor is 1 (Street B is empty and a car comes to Street A).
* **State S3 (A: Red, B: Yellow)**: The timer starts again. It waits for 5 clock cycles, then goes back to the start (S0).
