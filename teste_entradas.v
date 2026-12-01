// Teste: KEY1 grava uma cor sorteada na memoria e liga o tempo, a jogada reinicia o tempo
module teste_entradas (
	input clk,
	input rst,
	input inicio,
	input jogada,
	output escreve,
	output zera_tempo,
	output reg contando,
	output reg [5:0] tamanho
);

	assign escreve    = (tamanho == 6'd32) ? 1'b0 : inicio;	// para em 32 cores
	assign zera_tempo = inicio ? 1'b1 : jogada;

	always @(posedge clk) begin
		if(rst) begin
			tamanho  <= 0;
			contando <= 0;
		end else begin
			if(escreve)
				tamanho <= tamanho + 1;
			if(inicio)
				contando <= 1;
		end
	end

endmodule
