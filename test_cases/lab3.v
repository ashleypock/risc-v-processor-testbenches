/* Tests the basic functionality of your processor components design code. */ 

// Code (FlipFlop):

/*
// q = 8'h00 on next posedge of clk. 
clk_tb = 1'b0; 
reset_tb = 1'b1; 
d_tb = 8'h00; 
#40; 
// Checks that reset prevents q from changing. 
// q = 8'h00 
d_tb = 8'hFF; 
#60; 
// Checks that q changes on the next posedge of clk once reset is 0. 
// q = 8'hFF on next posedge of clk. 
reset_tb = 1'b0; 
#20; 
// q = 8'hAA on next posedge of clk. 
d_tb = 8'hAA; 
#20; 
// Checks that value is held for a longer period of time. 
// q = 8'h55 on next posedge of clk. 
d_tb = 8'h55; 
#40; 
// q = 8'hF0 on next posedge of clk. 
d_tb = 8'hF0; 
#20; 
*/


// Code (InstMem): 

/*
// addr 0 - 3
// output = 32'h00007033
addr_tb = 8'h00; #20; 
// output = 32'h00100093
addr_tb = 8'h04; #20;
// output = 32'h00200113
addr_tb = 8'h08; #20; 
// output = 32'h00308193
addr_tb = 8'h0C; #20;
*/ 
/*
// addr 4 - 7
// output = 32'h00408213
addr_tb = 8'h10; #20; 
// output = 32'h00510293
addr_tb = 8'h14; #20; 
// output = 32'h00610313
addr_tb = 8'h18; #20; 
// output = 32'h00718393
addr_tb = 8'h1C; #20; 
*/ 

/*
// addr 8 - 11 
// output = 32'h00208433
addr_tb = 8'h20; #20; 
// output = 32'h404404b3
addr_tb = 8'h24; #20; 
// output = 32'h00317533
addr_tb = 8'h28; #20; 
// output = 32'h0041e5b3
addr_tb = 8'h2C; #20; 
*/ 

/*
// addr 12 - 15 
// output = 32'h0041a633
addr_tb = 8'h30; #20; 
// output = 32'h007346b3
addr_tb = 8'h34; #20; 
// output = 32'h4d34f713
addr_tb = 8'h38; #20; 
// output = 32'h8d35e793
addr_tb = 8'h3C; #20; 
*/ 

/*
// addr 16 - 18, 63 
// output = 32'h4d26a813
addr_tb = 8'h40; #20; 
// output = 32'h4d244893
addr_tb = 8'h44; #20; 
// output = 32'hXXXXXXXX
addr_tb = 8'h48; #20; 
// output = 32'hXXXXXXXX
addr_tb = 8'hFC; #20; 
// output = 32'hXXXXXXXX
addr_tb = 8'hFF; #20; 
*/

// Code (RegFile): 

/*
// rg_rd_data1 = 32'd0, rg_rd_data2 = 32'd0 just before 10 total time units. 
clk_tb = 1'b0; 

reset_tb = 1'b1; 
rg_wrt_en_tb = 1'b0; 
rg_rd_addr1_tb = 5'b0;  
rg_rd_addr2_tb = 5'b1; 
#10; 

// write reg 5
// rg_rd_data1 = 32'hDEADBEEF, rg_rd_data2 = 32'd0 just before 160 total time units. 
reset_tb = 1'b0; 
rg_wrt_en_tb = 1'b1; 
rg_wrt_addr_tb = 5'd5; 
rg_wrt_data_tb = 32'hDEADBEEF; 
rg_rd_addr1_tb = 5'd5; 
rg_rd_addr2_tb = 5'd0; 
#150; 

// write reg 0 
// rg_rd_data1 = 32'h12345678, rg_rd_data2 = 32'hDEADBEEF just before 320 total time units. 
reset_tb = 1'b0; 
rg_wrt_en_tb = 1'b1; 
rg_wrt_addr_tb = 5'd0; 
rg_wrt_data_tb = 32'h12345678; 
rg_rd_addr1_tb = 5'd0; 
rg_rd_addr2_tb = 5'd5;
#160; 

// write reg 31 
// rg_rd_data1 = 32'hCAFEBABE, rg_rd_data2 = 32'DEADBEEF just before 480 total time units. 
reset_tb = 1'b0; 
rg_wrt_en_tb = 1'b1;
rg_wrt_addr_tb = 5'd31; 
rg_wrt_data_tb = 32'hCAFEBABE; 
rg_rd_addr1_tb = 5'd31; 
rg_rd_addr2_tb = 5'd5; 
#160; 

// no write 
// rg_rd_data1 = 32'd0, rg_rd_data2 = 32'h12345678 just before 590 total time units. 
reset_tb = 1'b0; 
rg_wrt_en_tb = 1'b0;
rg_wrt_addr_tb = 5'd10; 
rg_wrt_data_tb = 32'hFFFFFFFF; 
rg_rd_addr1_tb = 5'd10; 
rg_rd_addr2_tb = 5'd0; 
#110; 

// reset after write
// rg_rd_data1 = 32'd0, rg_rd_data2 = 32'd0 just before 600 total time units. 
reset_tb = 1'b1; 
rg_wrt_en_tb = 1'b0;
rg_rd_addr1_tb = 5'd5; 
rg_rd_addr2_tb = 5'd31; 
#10; 

// simultaneous read after reset
// rg_rd_data1 = 32'd0, rg_rd_data2 = 32'd0 just before 610 total time units. 
reset_tb = 1'b0; 
rg_wrt_en_tb = 1'b0;
rg_rd_addr1_tb = 5'd0; 
rg_rd_addr2_tb = 5'd31; 
#10; 
*/
