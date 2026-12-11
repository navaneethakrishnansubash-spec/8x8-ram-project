`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 17:56:26
// Design Name: 
// Module Name: ram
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


module ram(
input clk,rst,wr_enb,
input [7:0] data_in,
input [2:0] wr_addr,rd_addr,
output reg [7:0] data_out
    );
    
    reg [7:0] mem[7:0];
    integer i;
    always@(posedge clk or posedge rst)
    begin
    if(rst)
    begin
    for(i=0;i<8;i=i+1)
    mem[i]<=0;
    
    end
    else
    begin
    if(wr_enb)
    mem[wr_addr]<=data_in;
    else if(wr_enb==0)
    data_out<=mem[rd_addr];
    
    
    end
    
    
    
    end
    
endmodule
