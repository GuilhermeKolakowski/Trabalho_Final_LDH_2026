// Teste: a cada KEY1 grava uma cor sorteada na memoria e guarda o ultimo switch jogado
module teste_entradas (
	input clk,
	input rst,
	input inicio,
	input jogada,
	input [1:0] cor,
	output escreve,
	output reg [5:0] tamanho,
	output reg [1:0] ultima_cor
);

	assign escreve = (tamanho == 6'd32) ? 1'b0 : inicio;	// para em 32 cores

	always @(posedge clk) begin
		if(rst) begin
			tamanho    <= 0;
			ultima_cor <= 0;
		end else begin
			if(escreve)
				tamanho <= tamanho + 1;
			if(jogada)
				ultima_cor <= cor;
		end
	end

endmodule
