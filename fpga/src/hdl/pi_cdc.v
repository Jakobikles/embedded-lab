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
    
    reg req_c = 1'b0;
    reg go_a = 1'b0;
    (* ASYNC_REG = "TRUE" *) reg [1:0] running = 2'b00;
    (* ASYNC_REG = "TRUE" *) reg [1:0] req_sync = 2'b00;
    reg ack_c = 1'b0;
    
    //pi Monte Carlo resents from run combined with part 1 clk reset synchronizer output
    always @(posedge aclk)
        go_a <= arst_n & arun;
        
    always @(posedge clk) begin
    //running only high when arst_n = 1 and arun = 1
    running <= {running[0], go_a};
    req_sync <= {req_sync[0], areq};
    //req_c becomes equal to areq
    req_c = req_sync[1];
        if (req_c != ack_c) begin
            atrials <= trials;
            aover   <= over;
            ack_c   <= req_c;
        end
    end
    assign run = running[1];
    
    
    (* ASYNC_REG = "TRUE" *) reg [1:0] ack_sync = 2'b00;
    always @(posedge aclk)
        ack_sync <= {ack_sync[0], ack_c};
    //aack becomes equal to areq only after atrials and aover are settled
    assign aack = ack_sync[1];

endmodule
