module vga_controller (
	input wire clk,
	input wire reset,

	// RGB input from another module
	input wire dataIn,

	// VGA outputs
	output reg hsync,
	output reg vsync,
	output wire [3:0] red,
	output wire [3:0] green,
	output wire [3:0] blue
	);

	// (same timing parameters as before)

	localparam HVisible = 640;
	localparam HFront   = 16;
	localparam HSync    = 96;
	localparam HBack    = 48;
	localparam HTotal   = 800;

	localparam VVisible = 480;
	localparam VFront   = 10;
	localparam VSync    = 2;
	localparam VBack    = 33;
	localparam VTotal   = 525;

	reg [9:0] hCount = 0;
	reg [9:0] vCount = 0;

	// Clock divider
	reg clk25 = 0;
	always @(posedge clk)
		 clk25 <= ~clk25;

	// Counters
	always @(posedge clk25 or posedge reset) begin
		 if (reset)
			  hCount <= 0;
		 else if (hCount == HTotal - 1)
			  hCount <= 0;
		 else
			  hCount <= hCount + 1;
	end

	always @(posedge clk25 or posedge reset) begin
		 if (reset)
			  vCount <= 0;
		 else if (hCount == HTotal - 1) begin
			  if (vCount == VTotal - 1)
					vCount <= 0;
			  else
					vCount <= vCount + 1;
		 end
	end

	// Sync
	always @(*) begin
		 hsync = ~(hCount >= (HVisible + HFront) &&
					  hCount <  (HVisible + HFront + HSync));

		 vsync = ~(vCount >= (VVisible + VFront) &&
					  vCount <  (VVisible + VFront + VSync));
	end

	assign video_on = (hCount < HVisible) && (vCount < VVisible);


	// Output RGB (only when visible)
	assign red   = (video_on && dataIn) ? 4'b1111 : 4'b0000;
	assign green = (video_on && dataIn) ? 4'b1111 : 4'b0000;
	assign blue  = (video_on && dataIn) ? 4'b1111 : 4'b0000;

endmodule