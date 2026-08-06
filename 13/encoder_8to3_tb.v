`timescale 1ns/1ps

module encoder_8to3_tb;

reg  [7:0] D;
wire [2:0] Y;

encoder_8to3 uut(
    .D(D),
    .Y(Y)
);

initial begin

    $dumpfile("encoder_8to3.vcd");
    $dumpvars(0, encoder_8to3_tb);

    $display("Time\tInput\t\tOutput");
    $monitor("%0t\t%b\t%b",$time,D,Y);

    D = 8'b00000001; #10;
    D = 8'b00000010; #10;
    D = 8'b00000100; #10;
    D = 8'b00001000; #10;
    D = 8'b00010000; #10;
    D = 8'b00100000; #10;
    D = 8'b01000000; #10;
    D = 8'b10000000; #10;

    // Invalid inputs
    D = 8'b00000000; #10;
    D = 8'b00000011; #10;

    $finish;

end

endmodule