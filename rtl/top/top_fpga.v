`timescale 1ns / 1ps
module top_fpga (
    input wire clk,
    input wire reset
);
    wire [31:0] current_pc;
    wire        exception;
    wire [31:0] dmem_read_address;
    wire [31:0] dmem_write_address;
    wire [31:0] dmem_write_data;
    wire [3:0]  dmem_write_byte;
    wire        dmem_read_ready;
    wire        dmem_write_ready;
    wire [31:0] bram_rdata;
    wire [31:0] dmem_read_data_temp = bram_rdata;
    wire [31:0] inst_mem_address;
    wire [31:0] inst_mem_read_data;
    wire        inst_mem_is_ready;
    pipe pipe_u (
        .clk(clk), .reset(~reset), .stall(1'b0), .exception(exception), .pc_out(current_pc),
        .inst_mem_address(inst_mem_address), .inst_mem_is_valid(1'b1), .inst_mem_read_data(inst_mem_read_data), .inst_mem_is_ready(inst_mem_is_ready),
        .dmem_read_address(dmem_read_address), .dmem_read_ready(dmem_read_ready), .dmem_read_data_temp(dmem_read_data_temp),
        .dmem_read_valid(1'b1), .dmem_write_address(dmem_write_address), .dmem_write_ready(dmem_write_ready),
        .dmem_write_data(dmem_write_data), .dmem_write_byte(dmem_write_byte), .dmem_write_valid(1'b1)
    );
    instr_mem IMEM (.clk(clk), .pc(inst_mem_address), .instr(inst_mem_read_data));
    data_mem DMEM (.clk(clk), .re(dmem_read_ready), .raddr(dmem_read_address), .rdata(bram_rdata),
                   .we(dmem_write_ready), .waddr(dmem_write_address), .wdata(dmem_write_data), .wstrb(dmem_write_byte));
endmodule
