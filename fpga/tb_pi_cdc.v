`timescale 1ns/1ps

module tb_pi_cdc;

    reg aclk = 0;
    reg clk  = 0;
    always #10  aclk = ~aclk;  
    always #6.7 clk  = ~clk;      

    reg         arst_n = 0;
    reg         arun   = 0;
    reg         areq   = 0;
    reg  [31:0] trials = 0;
    reg  [31:0] over   = 0;
    wire        run, aack;
    wire [31:0] atrials, aover;

    pi_cdc dut (
        .aclk(aclk), .clk(clk),
        .arst_n(arst_n), .arun(arun), .areq(areq),
        .trials(trials), .over(over),
        .run(run), .atrials(atrials), .aover(aover), .aack(aack)
    );

    always @(posedge clk) begin
        if (!run) begin
            trials <= 0;
            over   <= 0;
        end else begin
            trials <= trials + 1;
            over   <= ~(trials + 1);
        end
    end

    integer    errors = 0;
    integer    i;
    reg [31:0] last = 0;

    task snapshot;
        begin
            @(negedge aclk);
            areq = ~areq;
            wait (aack == areq);
            @(negedge aclk);
            if (aover != ((atrials == 0) ? 32'd0 : ~atrials)) begin
                $display("FAIL: torn pair trials=%h over=%h", atrials, aover);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        repeat (10) @(negedge aclk);
        snapshot;
        if (atrials != 0) begin
            $display("FAIL: trials = %0d with run = 0", atrials);
            errors = errors + 1;
        end

        arst_n = 1;
        arun   = 1;
        wait (run);
        for (i = 0; i < 20; i = i + 1) begin
            repeat (i * 13) @(negedge aclk);
            snapshot;
            $display("snapshot %0d: trials=%0d over=%h", i, atrials, aover);
            if (atrials <= last) begin
                $display("FAIL: count not increasing");
                errors = errors + 1;
            end
            last = atrials;
        end

        @(negedge aclk);
        arun = 0;
        repeat (20) @(negedge aclk);
        snapshot;
        if (atrials != 0) begin
            $display("FAIL: arun = 0 did not clear (trials=%0d)", atrials);
            errors = errors + 1;
        end
        @(negedge aclk);
        arun = 1;
        wait (run);
        repeat (30) @(negedge aclk);
        snapshot;
        if (atrials == 0 || atrials >= last) begin
            $display("FAIL: did not restart from zero (trials=%0d)", atrials);
            errors = errors + 1;
        end
        repeat (300) @(negedge aclk);
        snapshot;
        last = atrials;

        @(negedge aclk);
        arst_n = 0;
        repeat (20) @(negedge aclk);
        snapshot;
        if (atrials != 0) begin
            $display("FAIL: arst_n = 0 did not clear (trials=%0d)", atrials);
            errors = errors + 1;
        end
        @(negedge aclk);
        arst_n = 1;
        wait (run);
        repeat (30) @(negedge aclk);
        snapshot;
        if (atrials == 0 || atrials >= last) begin
            $display("FAIL: did not restart from zero (trials=%0d)", atrials);
            errors = errors + 1;
        end

        if (errors == 0) $display("PASS: %0d errors", errors);
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end

    initial begin
        #5_000_000;
        $display("FAIL: timeout");
        $finish;
    end

endmodule
