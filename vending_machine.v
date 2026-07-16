// Code your design here
module vending_machine (
    input clk, 
    input reset,
    input [1:0] item_select,  // 2-bit item selection
    input [1:0] coin,         // 2-bit coin input
    output reg balance,       // Balance output
    output reg dispense       // Dispense output
);

// Parameters for item cost
parameter ITEM0_COST = 2'b01;  // Item 0 costs 1
parameter ITEM1_COST = 2'b10;  // Item 1 costs 2
parameter ITEM2_COST = 2'b11;  // Item 2 costs 3

reg [1:0] total_coin;  // To store the total inserted coins

always @(posedge clk or posedge reset) begin
    if (reset) begin
        total_coin <= 2'b00;  // Reset the total inserted coins
        balance <= 1'b0;      // No balance
        dispense <= 1'b0;     // No dispense
    end else begin
        total_coin <= total_coin + coin;  // Add inserted coin to total

        case (item_select)
            2'b00: begin
                if (total_coin >= ITEM0_COST) begin
                    dispense <= 1'b1;  // Dispense item
                    total_coin <= total_coin - ITEM0_COST;  // Update total coins
                end else begin
                    dispense <= 1'b0;  // No dispense
                end
            end
            2'b01: begin
                if (total_coin >= ITEM1_COST) begin
                    dispense <= 1'b1;  // Dispense item
                    total_coin <= total_coin - ITEM1_COST;  // Update total coins
                end else begin
                    dispense <= 1'b0;  // No dispense
                end
            end
            2'b10: begin
                if (total_coin >= ITEM2_COST) begin
                    dispense <= 1'b1;  // Dispense item
                    total_coin <= total_coin - ITEM2_COST;  // Update total coins
                end else begin
                    dispense <= 1'b0;  // No dispense
                end
            end
            default: begin
                dispense <= 1'b0;  // No dispense for invalid item
            end
        endcase

        // Update balance output
        if (total_coin == 2'b00) begin
            balance <= 1'b0;  // No balance
        end else begin
            balance <= 1'b1;  // Balance exists
        end
    end
end

endmodule
