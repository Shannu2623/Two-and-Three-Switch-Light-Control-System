`timescale 1ns/1ps
module tb_light_control;
    import light_control_pkg::*;

    // Instantiate interface and DUT
    light_if dif();
    light_control_nor dut (.switch1(dif.switch1), .switch2(dif.switch2), .light(dif.light));

    // Connect virtual interface to test class
    light_test test;  // Fixed: Declare outside procedural block
    initial begin
        $display("\n[INFO] Starting NOR-based light control test...");
        test = new(dif);  // Instantiation inside procedural block
        test.run_test();
        #50 $finish;
    end

    // Waveform dumping (for debugging)
    initial begin
        $dumpfile("light_control.vcd");
        $dumpvars(1, dut);
    end
endmodule



