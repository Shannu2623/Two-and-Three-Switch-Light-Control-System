module light_control_bhev (
    input  switch1,
    input  switch2,
    input  switch3,
    output reg light
);

    // Combinational logic: light is ON only when exactly two switches are ON
    always@(*) begin
        light = ((switch1 + switch2 + switch3) == 2'b10) ? 1'b1 : 1'b0;
    end

endmodule