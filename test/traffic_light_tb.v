`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
wire [2:0] light;

traffic_light DUT(clk, light);

// clock generation
initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("waves/waveform.vcd");
    $dumpvars(0, traffic_light_tb);

    $monitor($time, " RGY = %b", light);

    #100 $finish;
end

endmodule