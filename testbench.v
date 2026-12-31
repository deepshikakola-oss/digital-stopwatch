
module testbench;

    reg clk, reset, start, stop;
    wire [5:0] seconds, minutes;

    stopwatch uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .stop(stop),
        .seconds(seconds),
        .minutes(minutes)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        start = 0;
        stop = 0;

        #10 reset = 0;

        // Start stopwatch
        #10 start = 1;
        #10 start = 0;

        // Allow counting
        #100;

        // Pause stopwatch
        stop = 1;
        #10 stop = 0;

        #30;

        // Start again
        start = 1;
        #10 start = 0;

        #50;

        // Reset stopwatch
        reset = 1;
        #10 reset = 0;

        #20;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | Running=%b | Minutes=%0d | Seconds=%0d",
                 $time, uut.running, minutes, seconds);
    end

endmodule
