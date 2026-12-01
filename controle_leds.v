// Controle dos LEDs: sequencia, switches do jogador, game over e vitoria
module controle_leds (
	input mostrando,
	input aguardando,
	input game_over,
	input vitoria,
	input pisca,			// clock de 1 s
	input [3:0] seq_leds,	// LEDs da sequencia
	input [3:0] sw,
	output reg [9:0] leds
);

	always @(*) begin
		if(game_over) begin
			if(pisca)
				leds = 10'b1111111111;	// todos piscam juntos
			else
				leds = 10'b0000000000;
		end else if(vitoria)
			leds = 10'b1111111111;		// todos acesos
		else if(mostrando)
			leds = {6'b000000, seq_leds};
		else if(aguardando)
			leds = {6'b000000, sw};
		else
			leds = 10'b0000000000;
	end

endmodule
