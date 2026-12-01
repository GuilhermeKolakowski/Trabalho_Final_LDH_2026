// Gerador pseudoaleatorio (LFSR de 8 bits): uma cor nova a cada clock
module lfsr (
	input clk,
	input rst,
	output [1:0] cor
);

	reg [7:0] q;

	always @(posedge clk) begin
		if(rst)
			q <= 8'd1;		// nao pode comecar em 0
		else
			q <= {q[6:0], q[7] ^ q[5] ^ q[4] ^ q[3]};
	end

	assign cor = q[1:0];

endmodule
