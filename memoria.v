// Memoria da sequencia: 32 cores de 2 bits em um registrador de 64 bits
module memoria (
	input clk,
	input rst,
	input zera,				// limpa a memoria (jogo novo)
	input escreve,
	input [4:0] end_escrita,
	input [1:0] cor_in,
	input [4:0] end_leitura,
	output [1:0] cor_out
);

	reg [63:0] seq;
	wire [63:0] nova, lida;

	assign nova = {62'd0, cor_in} << {end_escrita, 1'b0};	// cor na posicao certa
	assign lida = seq >> {end_leitura, 1'b0};				// posicao lida nos 2 bits de baixo

	always @(posedge clk) begin
		if(rst)
			seq <= 0;
		else if(zera)
			seq <= 0;
		else if(escreve)
			seq <= seq + nova;		// posicao estava em 0, entao somar = gravar
	end

	assign cor_out = lida[1:0];

endmodule
