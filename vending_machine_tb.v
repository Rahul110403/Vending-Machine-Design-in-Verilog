// Code your testbench here
// or browse Examples
module vending_machine_tb;

  // Inputs
  reg clk;
  reg reset;
  reg [1:0] item_select;
  reg [1:0] coin;

  // Outputs
  wire balance;
  wire dispense;

  // Instantiate the vending machine module
  vending_machine uut (
    .clk(clk),
    .reset(reset),
    .item_select(item_select),
    .coin(coin),
    .balance(balance),
    .dispense(dispense)
  );

  // Clock generation
  always #5 clk = ~clk;

  // Test cases
  initial begin
    // Initialize Inputs
    clk = 0;
    reset = 1;
    item_select = 2'b00;
    coin = 2'b00;

    // Wait for reset
    #10 reset = 0;
    
    // Test case 1: Insert coin (1), select item 0 (cost: 1)
    #10 coin = 2'b01; item_select = 2'b00; // Insert 1 coin for item 0
    #10 coin = 2'b00; // Check if item is dispensed
    #10;
    
    // Test case 2: Insert coin (2), select item 1 (cost: 2)
    #10 coin = 2'b10; item_select = 2'b01; // Insert 2 coins for item 1
    #10 coin = 2'b00; // Check if item is dispensed
    #10;
    
    // Test case 3: Insert coin (1), select item 1 (cost: 2) - insufficient coins
    #10 coin = 2'b01; item_select = 2'b01; // Insert 1 coin for item 1
    #10 coin = 2'b00; // No dispense should happen
    #10;
    
    // Test case 4: Insert coins (2), select item 2 (cost: 3) - insufficient coins
    #10 coin = 2'b10; item_select = 2'b10; // Insert 2 coins for item 2
    #10 coin = 2'b00; // No dispense should happen
    #10;
    
    // Test case 5: Insert coins (3), select item 2 (cost: 3)
    #10 coin = 2'b11; item_select = 2'b10; // Insert 3 coins for item 2
    #10 coin = 2'b00; // Item should be dispensed
    #10;

    // Test case 6: Reset the system and check
    #10 reset = 1; // Reset the system
    #10 reset = 0; // Back to normal operation
    #10;

    $stop; // End simulation
  end
   initial begin
    $dumpfile("dump.vcd");
    $dumpvars;
   end
  endmodule
