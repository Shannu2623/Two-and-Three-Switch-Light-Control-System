// two_way_led_tb.sv
`timescale 1ns/1ps
`include "tb_pkg.sv"
`include "led_if.sv"                                       I2115ASYI variant) THIS PART IS WHAT I AM WORKING ON THE THIS SPECFIC THING I WANT SO WHY CANT I COPT THE SCHEMATIC WHICH IS IN PAGE NUMBER 30 AND WHAT THE MEANING OF STAND ALONE MODE AND AND SPI MODE
`include "two_way_led.sv"

module two_way_led_tb;
  import tb_pkg::*;
  
  // Instantiate the interface.
  led_if led_intf();
  
  // Instantiate the DUT.
  two_way_led DUT (
    .sw1(led_intf.sw1),
    .sw2(led_intf.sw2),
    .led(led_intf.led)
  );
  
  // Object handles for the stimulus and scoreboard.
  Stimulus stim;
  Scoreboard sb;
  
  // Function to compute the expected LED output using XOR.
  function logic expected_led(input logic sw1, input logic sw2);
    expected_led = sw1 ^ sw2;
  endfunction
  
  // Test procedure: generates a series of test vectors, computes expected outcomes, and compares them.
  initial begin
    // Create instances of the derived classes.
    stim = new LedStimulus();
    sb   = new LedScoreboard();
    
    // Run several test iterations (e.g., 8 tests).
    for (int i = 0; i < 8; i++) begin
      // Generate individual test inputs.
      stim.generate(led_intf.sw1, led_intf.sw2);
      #10;  // Allow time for the DUT output to propagate.
      
      // Calculate the expected output: LED driven by the XOR (switch1 XOR switch2).
      logic exp = expected_led(led_intf.sw1, led_intf.sw2);
      
      // Compare the DUT’s output with the expected LED state.
      sb.compare(exp, led_intf.led);
    end
    
    $finish;
  end
  
endmodule