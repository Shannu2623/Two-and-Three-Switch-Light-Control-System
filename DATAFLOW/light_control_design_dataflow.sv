module light_control_design_dataflow (light_control_intf.design_port intf);
    // Dataflow logic using only NAND gates

    // Intermediate wires to implement the required logic
    wire not_sw1, not_sw2, not_sw3;
    wire and1, and2, and3;
    
    // Inverting sw1, sw2, and sw3 using NAND gates (NAND-ing a signal with itself performs a NOT)
    assign not_sw1 = ~(intf.sw1 & intf.sw1);
    assign not_sw2 = ~(intf.sw2 & intf.sw2);
    assign not_sw3 = ~(intf.sw3 & intf.sw3);

    // Creating NAND terms corresponding to AND conditions:
    // These wires will be 0 when the particular AND condition (e.g. sw1 & sw2 & ~sw3) is true.
    assign and1 = ~(intf.sw1 & intf.sw2 & not_sw3); // sw1 & sw2 & ~sw3
    assign and2 = ~(intf.sw1 & not_sw2 & intf.sw3);   // sw1 & ~sw2 & sw3
    assign and3 = ~(not_sw1 & intf.sw2 & intf.sw3);     // ~sw1 & sw2 & sw3

    // Final output light: combining the three NAND outputs with another NAND
    // This effectively implements an OR function over the conditions (when exactly two inputs are high)
    assign intf.light = ~(and1 & and2 & and3);
endmodule