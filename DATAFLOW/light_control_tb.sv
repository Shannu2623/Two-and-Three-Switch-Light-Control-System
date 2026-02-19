`timescale 1ns/1ps
module light_control_tb;
    import light_control_pkg::*;
    
    // Instantiate the interface
    light_control_intf intf();
    
    // Instantiate the design module using the design port from the interface
    light_control_design_dataflow dut(intf.design_port);
    
    initial begin
        // Test Case 1: No switches ON
        intf.sw1 = 0; intf.sw2 = 0; intf.sw3 = 0;
        #10;
        $display("Test 1 - No switches ON | Light: %b", intf.light);
    
        // Test Case 2: Only one switch ON
        intf.sw1 = 1; intf.sw2 = 0; intf.sw3 = 0;
        #10;
        $display("Test 2 - One switch ON | Light: %b", intf.light);
    
        // Test Case 3: Two switches ON (sw1 and sw2)
        intf.sw1 = 1; intf.sw2 = 1; intf.sw3 = 0;
        #10;
        $display("Test 3 - sw1 and sw2 ON | Light: %b", intf.light);
    
        // Test Case 4: Two switches ON (sw1 and sw3)
        intf.sw1 = 1; intf.sw2 = 0; intf.sw3 = 1;
        #10;
        $display("Test 4 - sw1 and sw3 ON | Light: %b", intf.light);
    
        // Test Case 5: Two switches ON (sw2 and sw3)
        intf.sw1 = 0; intf.sw2 = 1; intf.sw3 = 1;
        #10;
        $display("Test 5 - sw2 and sw3 ON | Light: %b", intf.light);
    
        // Test Case 6: All switches ON
        intf.sw1 = 1; intf.sw2 = 1; intf.sw3 = 1;
        #10;
        $display("Test 6 - All switches ON | Light: %b", intf.light);
    
        $finish;
    end
    
    // Assertion to verify correctness:
    // The "light" signal should be high (1) only when exactly two switches are on.
    always @(intf.light) begin
        logic [2:0] count = intf.sw1 + intf.sw2 + intf.sw3;
        assert((count == 2) == intf.light)
            else $error("Mismatch! Expected light=%b, got %b", (count == 2), intf.light);
    end
endmodule