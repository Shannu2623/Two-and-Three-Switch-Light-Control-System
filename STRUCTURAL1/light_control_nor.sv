module light_control_nor (
    input  wire switch1, switch2,
    output wire light
);
    wire nor_out;

    // Implement OR using NOR (OR = NOT(NOR(A, B)))
    nor(nor_out, switch1, switch2);  // NOR gate
    nor(light, nor_out, nor_out);    // NOT operation using NOR(A, A)

endmodule 


