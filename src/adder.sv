// src/adder.sv
module adder #(parameter WIDTH = 4) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] sum,
    output logic             carry
);

    // Simple binary addition with carry out
    assign {carry, sum} = a + b;

endmodule
