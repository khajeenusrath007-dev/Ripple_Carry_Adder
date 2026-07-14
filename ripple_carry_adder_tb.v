module ripple_carry_adder_tb;

    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    // Instantiate the ripple carry adder (device under test)
    ripple_carry_adder DUT (
        .A(A), .B(B), .Cin(Cin),
        .Sum(Sum), .Cout(Cout)
    );

    initial begin
        $dumpfile("ripple_carry_adder_tb.vcd");
        $dumpvars(0, ripple_carry_adder_tb);

        // Test 1: 0000 + 0000, Cin=0
        A = 4'b0000; B = 4'b0000; Cin = 0; #10;

        // Test 2: 0011 + 0001, Cin=0 (simple addition, no carry)
        A = 4'b0011; B = 4'b0001; Cin = 0; #10;

        // Test 3: 1111 + 0001, Cin=0 (full ripple, should overflow to 10000)
        A = 4'b1111; B = 4'b0001; Cin = 0; #10;

        // Test 4: 1111 + 1111, Cin=1 (max values + carry in)
        A = 4'b1111; B = 4'b1111; Cin = 1; #10;

        // Test 5: 1010 + 0101, Cin=0 (alternating bits)
        A = 4'b1010; B = 4'b0101; Cin = 0; #10;

        $finish;
    end

    initial begin
        $monitor("Time=%0t A=%b B=%b Cin=%b | Sum=%b Cout=%b", 
                  $time, A, B, Cin, Sum, Cout);
    end

endmodule