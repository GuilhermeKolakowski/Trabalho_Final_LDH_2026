// Teste das entradas: conta os inicios e as jogadas e guarda a ultima cor
module teste_entradas (
	input clk,
	input rst,
	input inicio,
	input jogada,
	input [1:0] cor,
	output reg [3:0] n_inicio,
	output reg [3:0] n_jogadas,
	output reg [1:0] ultima_cor
);

	always @(posedge clk) begin
		if(rst) begin
			n_inicio   <= 0;
			n_jogadas  <= 0;
			ultima_cor <= 0;
		end else begin
			if(inicio)
				n_inicio <= n_inicio + 1;
			if(jogada) begin
				n_jogadas  <= n_jogadas + 1;
				ultima_cor <= cor;
			end
		end
	end

endmodule
