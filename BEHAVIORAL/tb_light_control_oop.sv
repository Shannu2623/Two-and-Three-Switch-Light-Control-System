`timescale 1ns/1ps
import light_test_pkg::*;

module tb_light_control_oop;

    // Instantiate the interface
    light_if lif();

    // Instantiate the DUT (Design Under Test)
    light_control_bhev dut (
        .switch1(lif.switch1),
        .switch2(lif.switch2),
        .switch3(lif.switch3),
        .light(lif.light)
    );

    // Dump waveform for simulation analysis (e.g., GTKWave)
    initial begin
        $dumpfile("light_output.vcd");
        $dumpvars(0, tb_light_control_oop);
    end

    // Main testbench stimulus
    initial begin
        light_test test;
        test = new(lif); // Pass interface to test class

        $display("Starting test...");

        test.test_none_on();  #10;
        test.test_one_on();   #30;
        test.test_two_on();   #30;
        test.test_all_on();   #10;

        $display("Test completed.");
        #10 $finish;
    end

endmodule