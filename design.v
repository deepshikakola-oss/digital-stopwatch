
module stopwatch (
    input clk,
    input reset,
    input start,
    input stop,
    output reg [5:0] seconds,
    output reg [5:0] minutes
);

    reg running;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            seconds <= 0;
            minutes <= 0;
            running <= 0;
        end
        else begin

            if (start)
                running <= 1;

            if (stop)
                running <= 0;

            if (running && !stop) begin
                if (seconds == 59) begin
                    seconds <= 0;

                    if (minutes == 59)
                        minutes <= 0;
                    else
                        minutes <= minutes + 1;
                end
                else begin
                    seconds <= seconds + 1;
                end
            end
        end
    end

endmodule
