module bin2bcd_18(
   input [17:0] bin,        // 18-bit input
   output reg [21:0] bcd     // 22-bit output
);

   integer i;

   always @(bin) begin
      // Reset BCD to zero at the beginning of each evaluation
      bcd = 22'b0;

      for (i = 0; i < 18; i = i + 1) begin
         // Check each 4-bit BCD group for values greater than or equal to 5
         if (bcd[3:0] >= 5) bcd[3:0] = bcd[3:0] + 3;
         if (bcd[7:4] >= 5) bcd[7:4] = bcd[7:4] + 3;
         if (bcd[11:8] >= 5) bcd[11:8] = bcd[11:8] + 3;
         if (bcd[15:12] >= 5) bcd[15:12] = bcd[15:12] + 3;
         if (bcd[19:16] >= 5) bcd[19:16] = bcd[19:16] + 3;
         if (bcd[21:20] >= 5) bcd[21:20] = bcd[21:20] + 3;

         // Shift existing BCD to the left and add the next input bit
         bcd = {bcd[20:0], bin[17 - i]};
      end
   end

endmodule
