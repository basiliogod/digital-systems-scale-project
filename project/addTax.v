module AdicionaTaxa(
  input [17:0] preco_produto,
  input botao_fimcompra,
  input [10:0] taxa,
  output reg [17:0] preco_total

);
  always @(preco_produto, taxa)
  begin
    preco_total = preco_produto + (preco_produto * taxa / 100);

end
endmodule
