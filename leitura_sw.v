// Leitura dos switches: subir e descer o switch = 1 jogada
module leitura_sw (
	input clk,
	input rst,
	input [3:0] sw,
	output jogada,
	output reg [1:0] cor
);

	wire [3:0] solto;

	edge_detector ed0 (.clk(clk), .rst(rst), .button(sw[0]), .but_press(), .but_release(solto[0]));
	edge_detector ed1 (.clk(clk), .rst(rst), .button(sw[1]), .but_press(), .but_release(solto[1]));
	edge_detector ed2 (.clk(clk), .rst(rst), .button(sw[2]), .but_press(), .but_release(solto[2]));
	edge_detector ed3 (.clk(clk), .rst(rst), .button(sw[3]), .but_press(), .but_release(solto[3]));

	assign jogada = (solto == 4'b0000) ? 1'b0 : 1'b1;

	always @(*) begin
		case(solto)
			4'b0010: cor = 2'd1;
			4'b0100: cor = 2'd2;
			4'b1000: cor = 2'd3;
			default: cor = 2'd0;
		endcase
	end

endmodule
