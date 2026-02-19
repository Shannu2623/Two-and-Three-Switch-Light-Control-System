interface light_if;
    logic switch1, switch2;  // Input switches
    logic light;             // Output light

    // Task for setting inputs
    task set_inputs(logic s1, logic s2);
        switch1 = s1;
        switch2 = s2;
    endtask
endinterface

