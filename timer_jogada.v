// Tempo da jogada: conta 5 s com o clock de 1 ms e avisa quando acaba
module timer_jogada (
	input rst,
	input clk,				// clock de 1 ms
	input conta,			// 1: tempo correndo, 0: parado em 5 s
	input zera,				// volta para 5 s (jogada feita)
	output reg [2:0] segundos,	// tempo restante (5 a 0)
	output reg timeout		// 1 quando o tempo acabou
);

	reg [9:0] ms;	// 1023 > 999

	always @(posedge clk) begin
		if(rst) begin
			ms       <= 0;
			segundos <= 5;
		end else if(conta == 0) begin
			ms       <= 0;
			segundos <= 5;
		end else if(zera) begin
			ms       <= 0;
			segundos <= 5;
		end else if(segundos > 0) begin
			if(ms == 10'd999) begin		// passou 1 s
				ms       <= 0;
				segundos <= segundos - 1;
			end else begin
				ms <= ms + 1;
			end
		end
	end

	always @(*) begin
		if(segundos == 0)
			timeout = 1;
		else
			timeout = 0;
	end

endmodule
