`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/10/2026 10:25:36 AM
// Design Name: 
// Module Name: sequence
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


module sequence(

    input clk,
    input rst,
    input A,
    output out
    
    );
    
    reg out_temp;
    reg [2:0]current_state;
    reg [2:0]next_state;
    
    // parameters 
    parameter S0=3'd0;
    parameter S1=3'd1;
    parameter S2=3'd2;
    parameter S3=3'd3;
    parameter S4=3'd4;
    parameter S5=3'd5;
    parameter S6=3'd6;
    
    assign out=out_temp;
    
    //state register 
    always @(posedge clk or posedge rst)
       begin
         if (rst) current_state<=S0;
         else current_state<=next_state;
       end
       
     // next state logic 
     always @(*)
       begin
        case(current_state)
        
           S0: next_state=(A==1)? S1 : S0;
           S1: next_state=(A==0)? S2 : S1;
           S2: next_state=(A==1)? S3 : S0;
           S3: next_state=(A==0)? S4 : S1;
           S4: next_state=(A==1)? S5 : S0;
           S5: next_state=(A==0)? S6 : S1;
           S6: next_state=(A==1)? S5 : S0;
           default : next_state <=S0;
         endcase
        end
     // output state
     always@(*) begin
      case(current_state)
      
           S0: out_temp=0;
           S1: out_temp=0;
           S2: out_temp=0;
           S3: out_temp=0;
           S4: out_temp=0;
           S5: out_temp=0;
           S6: out_temp=1;
           default : out_temp=0;
       endcase
      end  
            
                      
endmodule
