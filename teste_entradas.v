// Teste das entradas: conta os inicios e as jogadas, guarda a ultima cor e sorteia uma cor no inicio
module teste_entradas (
	input clk,
	input rst,
	input inicio,
	input jogada,
	input [1:0] cor,
	input [1:0] sorteio,
	output reg [3:0] n_inicio,
	output reg [3:0] n_jogadas,
	output reg [1:0] ultima_cor,
	output reg [1:0] cor_sorteada
);

	always @(posedge clk) begin
		if(rst) begin
			n_inicio     <= 0;
			n_jogadas    <= 0;
			ultima_cor   <= 0;
			cor_sorteada <= 0;
		end else begin
			if(inicio) begin
				n_inicio     <= n_inicio + 1;
				cor_sorteada <= sorteio;
			end
			if(jogada) begin
				n_jogadas  <= n_jogadas + 1;
				ultima_cor <= cor;
			end
		end
	end

endmodule
