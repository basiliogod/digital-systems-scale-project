module balance_subtractor(input [11:0] a, input [10:0] Tare, output [11:0] result, output Borrow);
  assign result = a - Tare;
  assign Borrow = (a < Tare);
endmodule
