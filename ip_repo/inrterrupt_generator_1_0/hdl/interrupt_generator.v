`timescale 1ns / 1ps

module interrupt_generator (
    input  wire sys_clk,
    input  wire sys_rst_n,
    input  wire int_en,
    input  wire int_clr,
    input  wire sig_in,
    output reg  int_out
);

    reg sig_in_d;

    always @(posedge sys_clk) begin
        if (!sys_rst_n) begin
            sig_in_d <= 1'b0;
            int_out  <= 1'b0;
        end else begin
            sig_in_d <= sig_in;

            if (int_clr)
                int_out <= 1'b0;
            else if (int_en && sig_in && !sig_in_d)
                int_out <= 1'b1;
        end
    end

endmodule