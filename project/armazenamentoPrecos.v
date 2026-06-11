module ArmazenamentoPrecos (
    input wire [1:0] identificador_produto,
    output reg [8:0] preco_por_kg
);

    // Lógica para selecionar o preço com base no identificador do produto
    always @*
        case (identificador_produto)
            2'b00: preco_por_kg = 150;   // Maracujá
            2'b01: preco_por_kg = 100;     // Banana
            2'b10: preco_por_kg = 200;  // Tangerina
            
        endcase

endmodule
