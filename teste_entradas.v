// Teste: KEY1 grava uma cor sorteada e mostra a sequencia, depois o tempo da jogada comeca
module teste_entradas (
	input clk,
	input rst,
	input inicio,
	input show_done,
	output escreve,
	output reg contando,
	output reg [5:0] tamanho
);

	assign escreve = (tamanho == 6'd32) ? 1'b0 : inicio;	// para em 32 cores

	always @(posedge clk) begin
		if(rst) begin
			tamanho  <= 0;
			contando <= 0;
		end else begin
			if(escreve)
				tamanho <= tamanho + 1;
			if(inicio)
				contando <= 0;		// mostrando: tempo parado
			else if(show_done)
				contando <= 1;		// terminou de mostrar: tempo corre
		end
	end

endmodule
