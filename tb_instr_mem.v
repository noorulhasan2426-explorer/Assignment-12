`timescale 1ns/1ps
module tb_instr_mem;

reg [31:0] pc;
wire [31:0] instr;

instruction_memory dut (.pc(),.instr());

initial begin

pc = 0;

repeat (8) begin
#10;
$display("%4t | 0.%08h | 0.%08h", $time,pc,insrt);
pc=pc+4;
end

$display("------------------------------------");
$finish;
end

endmodule
