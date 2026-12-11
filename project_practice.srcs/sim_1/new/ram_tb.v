`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 18:05:21
// Design Name: 
// Module Name: ram_tb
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




module ram_tb;

    reg clk, rst, wr_enb;
    reg [7:0] data_in;
    reg [2:0] wr_addr, rd_addr;

    wire [7:0] data_out;

    // DUT instantiation
    ram uut (
        .clk(clk),
        .rst(rst),
        .wr_enb(wr_enb),
        .data_in(data_in),
        .wr_addr(wr_addr),
        .rd_addr(rd_addr),
        .data_out(data_out)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial
    begin
        // Initial values
        clk = 0;
        rst = 0;
        wr_enb = 0;
        data_in = 0;
        wr_addr = 0;
        rd_addr = 0;

        // Apply reset
        #10 rst = 1;
        #10 rst = 0;

        // Write 25 into location 1
        #10;
        wr_enb = 1;
        wr_addr = 3'b001;
        data_in = 8'd25;

        // Write 50 into location 2
        #10;
        wr_addr = 3'b010;
        data_in = 8'd50;

        // Write 100 into location 3
        #10;
        wr_addr = 3'b011;
        data_in = 8'd100;

        // Read location 1
        #10;
        wr_enb = 0;
        rd_addr = 3'b001;

        // Read location 2
        #10;
        rd_addr = 3'b010;

        // Read location 3
        #10;
        rd_addr = 3'b011;

        // Read location 0
        #10;
        rd_addr = 3'b000;

        #20;
        $finish;
    end

    initial
    begin
        $monitor("Time=%0t rst=%b wr_enb=%b wr_addr=%d rd_addr=%d data_in=%d data_out=%d",
                  $time, rst, wr_enb, wr_addr, rd_addr, data_in, data_out);
    end

endmodule

