`define PARADO  2'b00
`define ACESO   2'b01
`define APAGADO 2'b10
`define FIM     2'b11

// Mostra a sequencia nos LEDs: uma cor por vez, da posicao 0 ate tamanho-1
module mostra_seq (
	input clk,					// clock de 1 ms
	input rst,
	input mostra,				// pulso: comeca a mostrar
	input [5:0] tamanho,		// quantas cores mostrar
	input [1:0] cor,			// cor lida da memoria
	output reg [4:0] posicao,	// endereco de leitura da memoria
	output reg [3:0] leds,
	output show_done
);

	reg [1:0] state;
	reg [1:0] nextState;
	reg [9:0] ms;
	wire ultima;

	assign ultima = (({1'b0, posicao} + 6'd1) == tamanho) ? 1'b1 : 1'b0;

	always @(posedge clk) begin
		if(rst)
			state <= `PARADO;
		else
			state <= nextState;
	end

	always @(*) begin
		case(state)
			`PARADO:	nextState = mostra ? `ACESO : `PARADO;
			`ACESO:		nextState = (ms == 10'd599) ? `APAGADO : `ACESO;	// 600 ms aceso
			`APAGADO: begin													// 200 ms apagado
				if(ms == 10'd199)
					nextState = ultima ? `FIM : `ACESO;
				else
					nextState = `APAGADO;
			end
			`FIM:		nextState = `PARADO;
		endcase
	end

	// tempo de cada estado e posicao da sequencia
	always @(posedge clk) begin
		if(rst) begin
			ms      <= 0;
			posicao <= 0;
		end else if(state == `ACESO) begin
			if(ms == 10'd599)
				ms <= 0;
			else
				ms <= ms + 1;
		end else if(state == `APAGADO) begin
			if(ms == 10'd199) begin
				ms      <= 0;
				posicao <= posicao + 1;
			end else begin
				ms <= ms + 1;
			end
		end else begin
			ms      <= 0;
			posicao <= 0;
		end
	end

	// cor -> LED
	always @(*) begin
		if(state == `ACESO) begin
			case(cor)
				2'd0: leds = 4'b0001;
				2'd1: leds = 4'b0010;
				2'd2: leds = 4'b0100;
				2'd3: leds = 4'b1000;
			endcase
		end else begin
			leds = 4'b0000;
		end
	end

	assign show_done = (state == `FIM);

endmodule
