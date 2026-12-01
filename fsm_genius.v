`define ESPERA    4'b0000
`define INICIA    4'b0001
`define SORTEIA   4'b0010
`define MOSTRA    4'b0011
`define AGUARDA   4'b0100
`define CONFERE   4'b0101
`define ACERTOU   4'b0110
`define PAUSA     4'b0111
`define GAME_OVER 4'b1000
`define VITORIA   4'b1001

// FSM principal do Genius
module fsm_genius (
	input clk,					// clock de 1 ms
	input rst,
	input inicio,				// KEY1
	input jogada,				// switch subiu e desceu
	input [1:0] cor,			// cor da jogada
	input [1:0] cor_esperada,	// cor lida da memoria
	input show_done,
	input timeout,
	output zera,				// limpa a memoria
	output escreve,				// grava a cor sorteada
	output mostrando,
	output aguardando,
	output ponto,				// completou um nivel
	output game_over,
	output vitoria,
	output reg [5:0] nivel,		// tamanho da sequencia
	output reg [4:0] indice		// qual cor da sequencia o jogador esta fazendo
);

	reg [3:0] state;
	reg [3:0] nextState;
	reg [1:0] cor_jogada;
	reg [9:0] ms;

	always @(posedge clk) begin
		if(rst)
			state <= `ESPERA;
		else
			state <= nextState;
	end

	always @(*) begin
		case(state)
			`ESPERA:	nextState = inicio ? `INICIA : `ESPERA;
			`INICIA:	nextState = `SORTEIA;
			`SORTEIA:	nextState = `MOSTRA;
			`MOSTRA:	nextState = show_done ? `AGUARDA : `MOSTRA;
			`AGUARDA: begin
				if(timeout)
					nextState = `GAME_OVER;
				else if(jogada)
					nextState = `CONFERE;
				else
					nextState = `AGUARDA;
			end
			`CONFERE: begin
				if(cor_jogada == cor_esperada) begin
					if(({1'b0, indice} + 6'd1) == nivel)
						nextState = `ACERTOU;		// acertou a ultima
					else
						nextState = `AGUARDA;		// acertou, falta cor
				end else begin
					nextState = `GAME_OVER;			// errou
				end
			end
			`ACERTOU:	nextState = (nivel == 6'd32) ? `VITORIA : `PAUSA;
			`PAUSA:		nextState = (ms == 10'd999) ? `SORTEIA : `PAUSA;	// 1 s
			`GAME_OVER:	nextState = inicio ? `INICIA : `GAME_OVER;
			`VITORIA:	nextState = inicio ? `INICIA : `VITORIA;
			default:	nextState = `ESPERA;
		endcase
	end

	// nivel, indice, cor jogada e tempo da pausa
	always @(posedge clk) begin
		if(rst) begin
			nivel      <= 0;
			indice     <= 0;
			cor_jogada <= 0;
			ms         <= 0;
		end else begin
			if(state == `INICIA)
				nivel <= 0;
			if(state == `SORTEIA)
				nivel <= nivel + 1;

			if(state == `MOSTRA)
				indice <= 0;
			if(state == `CONFERE)
				indice <= indice + 1;

			if(jogada)
				cor_jogada <= cor;

			if(state == `PAUSA)
				ms <= ms + 1;
			else
				ms <= 0;
		end
	end

	assign zera       = (state == `INICIA);
	assign escreve    = (state == `SORTEIA);
	assign mostrando  = (state == `MOSTRA);
	assign aguardando = (state == `AGUARDA);
	assign ponto      = (state == `ACERTOU);
	assign game_over  = (state == `GAME_OVER);
	assign vitoria    = (state == `VITORIA);

endmodule
