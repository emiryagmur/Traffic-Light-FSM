`timescale 1ns / 1ps

module tb_traffic_light_fsm(); // Modül adýný senin dosya adýnla eþleþtirdim

    logic clk;
    logic reset;
    logic TAORB;
    logic [2:0] LA;
    logic [2:0] LB;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .TAORB(TAORB),
        .LA(LA),
        .LB(LB)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        TAORB = 1;

        #20; 
        reset = 0;
        
        #40;
        TAORB = 0;

        #80;
        TAORB = 1;

        #80;
        $finish;
    end

endmodule