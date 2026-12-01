`timescale 1ns/1ps

module pi_cdc (
    input  wire        aclk,
    input  wire        clk,
    input  wire        arst_n,
    input  wire        arun,
    input  wire        areq,
    input  wire [31:0] trials,
    input  wire [31:0] over,
    output wire        run,
    output reg  [31:0] atrials = 32'd0,
    output reg  [31:0] aover   = 32'd0,
    output wire        aack
);

    reg go_a = 1'b0;
    always @(posedge aclk)
        go_a <= arst_n & arun;

    (* ASYNC_REG = "TRUE" *) reg [1:0] running = 2'b00;
    always @(posedge clk)
        running <= {run_sync[0], go_a};
    assign run = running[1];

    (* ASYNC_REG = "TRUE" *) reg [1:0] req_sync = 2'b00;
    always @(posedge clk)
        req_sync <= {req_sync[0], areq};
    wire req_c = req_sync[1];

    reg ack_c = 1'b0;
    always @(posedge clk) begin
        if (req_c != ack_c) begin
            atrials <= trials;
            aover   <= over;
            ack_c   <= req_c;
        end
    end

    (* ASYNC_REG = "TRUE" *) reg [1:0] ack_sync = 2'b00;
    always @(posedge aclk)
        ack_sync <= {ack_sync[0], ack_c};
    assign aack = ack_sync[1];

endmodule
