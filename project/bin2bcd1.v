module bin2bcd (
   input [11:0] bin,      // 12-bit input
   output reg [15:0] bcd  // 16-bit output
);

   integer i;

   always @(bin) begin
      // Reset BCD to zero at the beginning of each evaluation
      bcd = 16'b0;

      for (i = 0; i < 12; i = i + 1) begin
         // Check each 4-bit BCD group for values greater than or equal to 5
         if (bcd[3:0] >= 5) bcd[3:0] = bcd[3:0] + 3;
         if (bcd[7:4] >= 5) bcd[7:4] = bcd[7:4] + 3;
         if (bcd[11:8] >= 5) bcd[11:8] = bcd[11:8] + 3;
         if (bcd[15:12] >= 5) bcd[15:12] = bcd[15:12] + 3;

         // Shift existing BCD to the left and add the next input bit
         bcd = {bcd[14:0], bin[11 - i]};
      end
   end

endmodule
