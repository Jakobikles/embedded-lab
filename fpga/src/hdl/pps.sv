module pps #(parameter FREQ_HZ = 50_000_000)(input wire clk, output reg pps);
// 32 bits is probably fine for this, 24 isn't enough
reg [31:0] counter = 0;

always @(posedge clk) begin
if (counter == FREQ_HZ)
counter <= 0;
else
counter <= counter + 1;

if (counter < FREQ_HZ/10)
pps <= 1;
else
pps <= 0;
end

endmodule