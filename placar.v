// Placar e recorde em decimal (dezena e unidade)
module placar (
	input clk,
	input rst,					// KEY0: zera placar e recorde
	input zera,					// jogo novo: zera so o placar
	input ponto,				// nivel completado
	output reg [3:0] pts_dez,
	output reg [3:0] pts_uni,
	output reg [3:0] rec_dez,
	output reg [3:0] rec_uni
);

	always @(posedge clk) begin
		if(rst) begin
			pts_dez <= 0;
			pts_uni <= 0;
		end else if(zera) begin
			pts_dez <= 0;
			pts_uni <= 0;
		end else if(ponto) begin
			if(pts_uni == 4'd9) begin	// 9 -> 0 e soma na dezena
				pts_uni <= 0;
				pts_dez <= pts_dez + 1;
			end else begin
				pts_uni <= pts_uni + 1;
			end
		end
	end

	always @(posedge clk) begin
		if(rst) begin
			rec_dez <= 0;
			rec_uni <= 0;
		end else if({pts_dez, pts_uni} > {rec_dez, rec_uni}) begin	// passou o recorde
			rec_dez <= pts_dez;
			rec_uni <= pts_uni;
		end
	end

endmodule
