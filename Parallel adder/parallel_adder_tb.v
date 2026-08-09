//======================================================
// Testbench for 4-bit Parallel Adder
//======================================================

`timescale 1ns/1ps

module parallel_adder_tb;

    reg [3:0] A;
    reg [3:0] B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    // Instantiate Parallel Adder
    parallel_adder uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin

        $monitor("Time=%0t | A=%b B=%b Cin=%b | Cout=%b Sum=%b",
                 $time, A, B, Cin, Cout, Sum);

        // Test Case 1: 3 + 2
        A = 4'b0011;
        B = 4'b0010;
        Cin = 0;
        #10;

        // Test Case 2: 5 + 7
        A = 4'b0101;
        B = 4'b0111;
        Cin = 0;
        #10;

        // Test Case 3: 9 + 6
        A = 4'b1001;
        B = 4'b0110;
        Cin = 0;
        #10;

        // Test Case 4: 15 + 1
        A = 4'b1111;
        B = 4'b0001;
        Cin = 0;
        #10;

        // Test Case 5: 7 + 8 + 1
        A = 4'b0111;
        B = 4'b1000;
        Cin = 1;
        #10;

        $finish;
    end

endmodule