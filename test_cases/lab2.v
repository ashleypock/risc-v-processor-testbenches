/* Tests the basic functionality of your ALU design code.*/ 

// AND/OR Operations Test Cases: 
/*
// Correct Result: 32'hffff_ffff
A_tb=32'hFFFF_FFFF; B_tb=32'hFFFF_FFFF; ctrl_tb = 4'b0000; #20; 
// Correct Result: 32'hffff_ffff
A_tb=32'hFFFF_FFFF; B_tb=32'hFFFF_FFFF; ctrl_tb = 4'b0001; #20; 
// Correct Result: 32'h0000_0000
A_tb=32'hAAAA_AAAA; B_tb=32'h5555_5555; ctrl_tb = 4'b0000; #20; 
// Correct Result: 32'hffff_ffff
A_tb=32'hAAAA_AAAA; B_tb=32'h5555_5555; ctrl_tb = 4'b0001; #20; 
// Correct Result: 32'h0224_4220
A_tb=32'h12345678; B_tb=32'h87654321; ctrl_tb = 4'b0000; #20; 
// Correct Result: 32'h9775_5779
A_tb=32'h12345678; B_tb=32'h87654321; ctrl_tb = 4'b0001; #20; 
// Correct Result: 32'h0000_0000
A_tb=32'h00000000; B_tb=32'hFFFFFFFF; ctrl_tb = 4'b0000; #20; 
// Correct Result: 32'hffff_ffff
A_tb=32'h00000000; B_tb=32'hFFFFFFFF; ctrl_tb = 4'b0001; #20; 
*/ 

// Signed Addition Operation Test Cases: 
/*
// Correct Result: 32'h8000_0000, Overflow = 1
A_tb=32'h7FFFFFFF; B_tb=32'h00000001; ctrl_tb = 4'b0010; #20; 
// Correct Result: 32'h7fff_fff, Overflow = 1
A_tb=32'h80000000; B_tb=32'hffffffff; ctrl_tb = 4'b0010; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h00000005; B_tb=32'hfffffffb; ctrl_tb = 4'b0010; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'hFFFFFFF6; B_tb=32'h0000000A; ctrl_tb = 4'b0010; #20; 
*/ 

// Signed Subtraction Operation Test Cases: 
/*
// Correct Result: 32'h0000_0005, Zero = 0 
A_tb=32'h0000000A; B_tb=32'h00000005; ctrl_tb = 4'b0110; #20; 
// Correct Result: 32'hffff_fffb 
A_tb=32'h00000005; B_tb=32'h0000000A; ctrl_tb = 4'b0110; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h0f0f0f0f; B_tb=32'h0f0f0f0f; ctrl_tb = 4'b0110; #20; 
// Correct Result: 32'h7fff_ffff, Overflow = 1
A_tb=32'h80000000; B_tb=32'h00000001; ctrl_tb = 4'b0110; #20; 
*/

// Less Than (Signed) Operation Test Cases: 
/*
// Correct Result: 32'h0000_0001 
A_tb=32'h80000000; B_tb=32'h7FFFFFFF; ctrl_tb = 4'b0111; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h7fffffff; B_tb=32'h80000000; ctrl_tb = 4'b0111; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h12345678; B_tb=32'h12345678; ctrl_tb = 4'b0111; #20; 
*/

// NOR Operation Test Cases: 
/*
// Correct Result: 32'hfff_ffff
A_tb=32'h00000000; B_tb=32'h00000000; ctrl_tb = 4'b1100; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'haaaaaaaa; B_tb=32'h55555555; ctrl_tb = 4'b1100; #20; 
// Correct Result: 32'h0000_0000, Zero = 1 
A_tb=32'h11111111; B_tb=32'heeeeeeee; ctrl_tb = 4'b1100; #20; 
*/ 

// Equal Comparison Operator Test Cases: 
/*
// Correct Result: 32'h0000_0001 
A_tb=32'hDEADBEEF; B_tb=32'hDEADBEEF; ctrl_tb = 4'b1111; #20; 
// Correct Result: 32'h0000_0000
A_tb=32'h00000001; B_tb=32'hfffffff; ctrl_tb = 4'b1111; #20; 
// Correct Result: 32'h0000_0001
A_tb=32'h00000000; B_tb=32'h00000000; ctrl_tb = 4'b1111; #20; 
*/ 

// Edge Cases: 
/*
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b0000; #20;
// Correct Result: 32'hffff_ffff
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b0001; #20; 
// Correct Result: 32'hffff_ffff
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b0010; #20; 
// Correct Result: 32'hffff_ffff, Overflow = 1
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b0110; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b1100; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b1111; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h7FFFFFFF; B_tb=32'h80000000; ctrl_tb = 4'b0111; #20;
*/ 

// More Edge Cases: 
/*
// Correct Result: 32'h0000_0000, Zero = 1
A_tb = 32'hffffffff; B_tb = 32'h00000001; ctrl_tb = 4'b0010; #20; 
// Correct Result: 32'hffff_fffe 
A_tb = 32'hffffffff; B_tb = 32'h00000001; ctrl_tb = 4'b0110; #20; 
*/ 

// Signed Addition (Default) Operation Test Cases: 
/*
// Correct Result: 32'h8000_0000, Overflow = 1
A_tb=32'h7FFFFFFF; B_tb=32'h00000001; ctrl_tb = 4'b0101; #20; 
// Correct Result: 32'h7fff_ffff, Overflow = 1
A_tb=32'h80000000; B_tb=32'hffffffff; ctrl_tb = 4'b0101; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'h00000005; B_tb=32'hfffffffb; ctrl_tb = 4'b0101; #20; 
// Correct Result: 32'h0000_0000, Zero = 1
A_tb=32'hFFFFFFF6; B_tb=32'h0000000A; ctrl_tb = 4'b0101; #20; 
*/
