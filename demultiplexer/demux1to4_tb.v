```verilog
`timescale 1ns/1ps

module demux1to4_tb;

    reg D;
    reg S1;
    reg S0;

    wire Y0;
    wire Y1;
    wire Y2;
    wire Y3;

    // Instantiate the DEMUX
    demux1to4 uut (
        .D(D),
        .S1(S1),
        .S0(S0),
        .Y0(Y0),
        .Y1(Y1),
        .Y2(Y2),
        .Y3(Y3)
    );

    initial begin

        // Generate waveform file
        $dumpfile("waveform.vcd");
        $dumpvars(0, demux1to4_tb);

        $display("Time\tD S1 S0\tY0 Y1 Y2 Y3");

        $monitor("%0t\t%b %b  %b\t%b  %b  %b  %b",
                 $time, D, S1, S0, Y0, Y1, Y2, Y3);

        // Test 1: D = 0
        D = 1'b0;

        S1 = 1'b0;
        S0 = 1'b0;
        #10;

        S1 = 1'b0;
        S0 = 1'b1;
        #10;

        S1 = 1'b1;
        S0 = 1'b0;
        #10;

        S1 = 1'b1;
        S0 = 1'b1;
        #10;

        // Test 2: D = 1
        D = 1'b1;

        S1 = 1'b0;
        S0 = 1'b0;
        #10;

        S1 = 1'b0;
        S0 = 1'b1;
        #10;

        S1 = 1'b1;
        S0 = 1'b0;
        #10;

        S1 = 1'b1;
        S0 = 1'b1;
        #10;

        $display("Simulation completed successfully.");

        $finish;
    end

endmodule
```
