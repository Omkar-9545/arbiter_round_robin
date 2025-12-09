//This is a counter in verilog

module arbiter # 
	(
		parameter N = 4
	)
	(
	input  logic clk,
	input  logic reset,
	input  logic [N-1:0] req_i,
	output logic [N-1:0] mask,	
	output logic [N-1:0] gnt_o
	);

	//Defining intermediate signals and wires
	logic [N-1:0] last_gnt;		//last granted port
        //logic [N-1:0] mask;		//mask to look into other side of last request served
	logic [N-1:0] masked_req;	// masked request
	logic [N-1:0] req_vec;		//request vector

	always@(posedge clk or negedge reset) begin
		if(~reset)
			last_gnt <= {N{1'b0}};
		else
			last_gnt <= gnt_o;
	end	

	//creating masked request
	assign masked_req = ~mask & req_i;

	//cheking if masked request contains anything and assigning req vector
	assign req_vec = |masked_req ? masked_req : req_i;
	
	//generating grant output
	assign gnt_o[0] = req_vec[0];
	for(genvar j=1; j < N; j=j+1) begin
		assign gnt_o[j] = req_vec[j] & ~|req_vec[j-1:0];	
	end	

	//creating mask
	always_comb begin
		mask = {N{1'b0}};
		mask[N-1] = last_gnt[N-1];
		for(integer i = N-2; i >= 0; i = i-1) begin
			mask[i] = mask[i+1] | last_gnt[i];
		end
	end	

endmodule	
