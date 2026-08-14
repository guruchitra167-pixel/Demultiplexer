`timescale 1ns/1ps

module tb_demux_1to4;

    reg D;
    reg S1;
    reg S0;

    wire Y0;
    wire Y1;
    wire Y2;
    wire Y3;

    // Instantiate 1:4 Demultiplexer
    demux_1to4 uut (
        .D(D),
        .S1(S1),
        .S0(S0),
        .Y0(Y0),
        .Y1(Y1),
        .Y2(Y2),
        .Y3(Y3)
    );

    // Generate waveform
    initial begin
        $dumpfile("demux.vcd");
        $dumpvars(0, tb_demux_1to4);
    end

    // Monitor output
    initial begin

        $monitor(
            "Time=%0t | D=%b | S1=%b S0=%b | Y0=%b Y1=%b Y2=%b Y3=%b",
            $time,
            D,
            S1,
            S0,
            Y0,
            Y1,
            Y2,
            Y3
        );

    end

    initial begin

        // Data input
        D = 1'b1;

        // -----------------------------
        // TEST 1: Select Y0
        // -----------------------------

        S1 = 1'b0;
        S0 = 1'b0;

        #10;

        // -----------------------------
        // TEST 2: Select Y1
        // -----------------------------

        S1 = 1'b0;
        S0 = 1'b1;

        #10;

        // -----------------------------
        // TEST 3: Select Y2
        // -----------------------------

        S1 = 1'b1;
        S0 = 1'b0;

        #10;

        // -----------------------------
        // TEST 4: Select Y3
        // -----------------------------

        S1 = 1'b1;
        S0 = 1'b1;

        #10;

        // Test with D = 0
        D = 1'b0;

        #10;

        $finish;

    end

endmodule