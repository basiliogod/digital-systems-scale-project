`timescale 1ns / 1ps

module geral_geral_sch_tb();

// Inputs
   reg [7:0] Tare;
   reg [8:0] preco_cent;
   reg [23:0] peso_sem_tara;
	wire [1:0] identificador_produto;
	integer i;

// Output
   wire Borrow;
   wire [27:0] preco_total;
   wire [27:0] peso;
	reg [8:0] preco_por_kg

// Bidirs

// Instantiate the UUT
   geral UUT (
		.Borrow(Borrow), 
		.Tare(Tare), 
		.peso_sem_tara(peso_sem_tara), 
		.preco_total(preco_total), 
		.peso(peso),
		.preco_por_kg(preco_por_kg),
		.identificador_produto(identificador_produto)
   );
   
// Initialize Inputs
   initial begin
       
       for (i = 0; i < 6; i = i + 1) begin
            case (i)
                0: begin 
					 Tare = 90; identificador_produto = 2'b00; peso_sem_tara = 100;
					 end
                1: begin
					 Tare = 90; identificador_produto = 2'b00; peso_sem_tara = 2010; 
					 end
                2: begin 
					 Tare = 90; identificador_produto = 2'b00; peso_sem_tara = 1530; 
					 end
                3: begin 
					 Tare = 90; identificador_produto = 2'b00; peso_sem_tara = 1530; 
					 end
                4: begin 
					 Tare = 90; identificador_produto = 2'b10; peso_sem_tara = 840; 
					 end
                5: begin 
					 Tare = 90; identificador_produto = 2'b01; peso_sem_tara = 840; 
					 end
                
            endcase
           
            #166;
       end
   end
endmodule
