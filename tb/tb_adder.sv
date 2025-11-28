// tb/tb_adder.sv
`timescale 1ns/1ps

module tb_adder;

  localparam WIDTH = 8;

  logic [WIDTH-1:0] a, b;
  logic [WIDTH-1:0] sum;
  logic             carry;

  // DUT instance
  adder #(.WIDTH(WIDTH)) dut (
    .a    (a),
    .b    (b),
    .sum  (sum),
    .carry(carry)
  );

  // Simple stimulus
  initial begin
    // Optional: waveform dump if you ever use another viewer
    // $dumpfile("wave.vcd");
    // $dumpvars(0, tb_adder);

    $display("Time  a  b  | carry sum");

    a = 0;  b = 0;  #10;
    a = 1;  b = 2;  #10;
    a = 3;  b = 4;  #10;
    a = 7;  b = 8;  #10;
    a = 15; b = 1;  #10;

    // Randomized tests
    repeat (10) begin
      a = $urandom_range(0, (1<<WIDTH)-1);
      b = $urandom_range(0, (1<<WIDTH)-1);
      #5;

      // Self-check
      if ({carry, sum} !== (a + b)) begin
        $display("ERROR: a=%0d b=%0d  got={%0b,%0d}  exp=%0d",
                  a, b, carry, sum, a + b);
      end else begin
        $display("%4t  %0d  %0d  |   %0b    %0d",
                  $time, a, b, carry, sum);
      end

      #5;
    end

    $display("Test finished.");
    #10 $finish;
  end

endmodule
