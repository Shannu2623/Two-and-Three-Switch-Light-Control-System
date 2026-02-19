interface light_control_intf;
    logic sw1, sw2, sw3;  // Switch signals
    logic light;          // Output light signal

    // Modport for design (signals flowing into the design)
    modport design_port (
        input sw1, sw2, sw3,
        output light
    );

    // Modport for testbench (signals driven by the testbench)
    modport tb_port (
        output sw1, sw2, sw3,
        input light
    );
endinterface