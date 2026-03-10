`timescale 1ns / 1ps

module traffic_light_fsm(
    input logic clk,
    input logic TAORB,
    input logic reset,
    output logic [2:0] LA,
    output logic [2:0] LB
);
    
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;
    
    typedef enum logic [1:0] {
        S0 = 2'b00,
        S1 = 2'b01,
        S2 = 2'b10,
        S3 = 2'b11
    } state_t;
    
    state_t current_state, next_state;
    
    logic [2:0] timer;
    logic       timer_en;
    logic       timer_reset;
    
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= S0;
            timer <= 3'd0;
        end
        else begin 
            current_state <= next_state;
            if (timer_reset) begin
                timer <= 3'd0;
            end   
            else if (timer_en) begin
                timer <= timer + 1;
            end     
        end  
    end

    always_comb begin
        next_state = current_state;
        LA = RED;
        LB = RED;
        timer_en = 1'b0;
        timer_reset = 1'b0;
        
        case(current_state)
            S0: begin
                LA = GREEN;
                LB = RED;
                timer_reset = 1'b1;
                if (~TAORB) begin
                    next_state = S1;
                end 
            end   
            
            S1: begin
                LA = YELLOW;
                LB = RED;
                timer_en = 1'b1;
                
                if (timer >= 3'd5) begin
                    next_state  = S2;
                    timer_reset = 1'b1;
                end
            end

            S2: begin
                LA = RED;
                LB = GREEN;
                timer_reset = 1'b1;
                
                if (TAORB) begin
                    next_state = S3;
                end
            end

            S3: begin
                LA = RED;
                LB = YELLOW;
                timer_en = 1'b1;
                
                if (timer >= 3'd5) begin
                    next_state  = S0;
                    timer_reset = 1'b1;
                end
            end

            default: begin
                next_state = S0;
            end
        endcase
    end
        
endmodule