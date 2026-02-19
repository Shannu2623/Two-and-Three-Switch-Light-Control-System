package light_test_pkg;

    class light_test;
        virtual light_if vif; // Virtual interface to connect to DUT

        // Constructor
        function new(virtual light_if vif);
            this.vif = vif;
        endfunction

        // Task to apply inputs and check output
        task apply_and_check(logic s1, s2, s3);
            vif.switch1 = s1;
            vif.switch2 = s2;
            vif.switch3 = s3;
            #1; // Delay for signal propagation

            // Check if light output matches expected value
            if ((s1 + s2 + s3) == 2 && vif.light !== 1)
                $display("FAIL: %b %b %b -> light=%b (should be 1)", s1, s2, s3, vif.light);
            else if ((s1 + s2 + s3) != 2 && vif.light !== 0)
                $display("FAIL: %b %b %b -> light=%b (should be 0)", s1, s2, s3, vif.light);
            else
                $display("PASS: %b %b %b -> light=%b", s1, s2, s3, vif.light);
        endtask

        // Test case: All switches OFF
        task test_none_on();
            $display("\nTEST: No switches ON");
            apply_and_check(0, 0, 0);
        endtask

        // Test case: Only one switch ON
        task test_one_on();
            $display("\nTEST: One switch ON");
            apply_and_check(1, 0, 0);
            apply_and_check(0, 1, 0);
            apply_and_check(0, 0, 1);
        endtask

        // Test case: Exactly two switches ON
        task test_two_on();
            $display("\nTEST: Exactly two switches ON");
            apply_and_check(1, 1, 0);
            apply_and_check(1, 0, 1);
            apply_and_check(0, 1, 1);
        endtask

        // Test case: All switches ON
        task test_all_on();
            $display("\nTEST: All switches ON");
            apply_and_check(1, 1, 1);
        endtask

        // Run all test cases in sequence
        task run();
            test_none_on();
            test_one_on();
            test_two_on();
            test_all_on();
        endtask

    endclass

endpackage