`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2026 12:36:41 PM
// Design Name: 
// Module Name: sequence_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module sequence_tb;
 reg clk_tb;
 reg rst_tb;
 reg A_tb;
 wire out_tb;
 // module instanciation 
  sequence uut (
        .clk(clk_tb),
        .rst(rst_tb),
        .A(A_tb),
        .out(out_tb)
    );
    
//defining clk period 
 always #5 clk_tb=~clk_tb;
 
 initial begin
 //initialization of values 
  clk_tb=0;
  rst_tb=1;
  A_tb=0;
 //start giving values 
  #10 rst_tb=0;
  A_tb=1; #10;
  A_tb=0; #10;
  A_tb=1; #10;
  A_tb=0; #10;
  A_tb=1; #10;
  A_tb=0; #10;// here ouput becomes 1 
  A_tb=1; #10;
  A_tb=0; #10;
  A_tb=1; #10;
  A_tb=0; #10;// here one more time output becomes 1
  A_tb=1; #10;
  A_tb=1; #10;
  A_tb=0; #10;
  A_tb=1; #10;
  A_tb=1; #10;
  A_tb=1; #10;
  A_tb=1; #10;
  
  // testing random sequences
  repeat(10) begin
            A_tb = $random & 1;
            #10;
        end
  
  #2000;
  $finish;
  
 end
 // monitoring values and printing them 
 initial begin
    $monitor("Time=%0t | A=%b | State Output=%b", $time, A_tb, out_tb);
end
  
endmodule
