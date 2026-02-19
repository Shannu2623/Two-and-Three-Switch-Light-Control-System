package light_control_pkg;
    virtual class test_base;
        pure virtual task run_test();
        
        virtual function bit check(bit expected, bit actual);
            if (expected != actual) begin
                $display("[ERROR @%0t] Expected=%b, Got=%b", $time, expected, actual);
                return 0;
            end
            return 1;
        endfunction
    endclass

    class light_test extends test_base;
        virtual light_if vif;
        int error_count = 0;

        function new(virtual light_if vif);
            this.vif = vif;
        endfunction

        task apply_and_check(logic s1, logic s2);
            vif.set_inputs(s1, s2);  // Use interface task
            #10;  // Propagation delay

            if (!check(s1 || s2, vif.light))  // Expected: OR logic
                error_count++;

            $display("[TEST] switch1=%b, switch2=%b, light=%b (Expected=%b)", 
                     s1, s2, vif.light, s1 || s2);
        endtask

        virtual task run_test();
            $display("\nStarting NOR-based light control test...");
            for (int i = 0; i < 4; i++) begin
                logic s1 = i[1];
                logic s2 = i[0];
                apply_and_check(s1, s2);
            end
            $display("Test complete. Errors: %0d", error_count);
        endtask
    endclass
endpackage

