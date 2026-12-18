`timescale 1ns / 1ps

module tb_interrupt_generator;

    reg sys_clk = 1'b0;
    reg sys_rst = 1'b1;
    reg int_en  = 1'b0;
    reg int_clr = 1'b0;
    reg sig_in  = 1'b0;
    wire int_out;

    interrupt_generator DUT (
        .sys_clk(sys_clk),
        .sys_rst(sys_rst),
        .int_en(int_en),
        .int_clr(int_clr),
        .sig_in(sig_in),
        .int_out(int_out)
    );

    always #10 sys_clk = ~sys_clk; // 20 ns period = 50 MHz

    task expect_irq;
        input expected;
        begin
            @(posedge sys_clk);
            #1;
            if (int_out !== expected) begin
                $display("FAIL at %0t: expected int_out=%b, got %b",
                         $time, expected, int_out);
                $finish;
            end
        end
    endtask

    initial begin
        $display("Test 1: Reset for five clocks");
        repeat (5) expect_irq(1'b0);

        $display("Test 2A: Enabled event held high for five clocks");
        @(negedge sys_clk);
        sys_rst = 1'b0;
        int_en = 1'b1;
        sig_in = 1'b1;
        repeat (3) expect_irq(1'b1);

        @(negedge sys_clk);
        int_clr = 1'b1;
        expect_irq(1'b0);

        @(negedge sys_clk);
        int_clr = 1'b0;
        expect_irq(1'b0); // sig_in is still high on the fifth clock

        $display("Test 2B: Disabled event held high for five clocks");
        @(negedge sys_clk);
        sig_in = 1'b0;
        int_en = 1'b0;
        expect_irq(1'b0);

        @(negedge sys_clk);
        sig_in = 1'b1;
        repeat (5) expect_irq(1'b0);

        $display("Test 3: Pending interrupt stays high until cleared");
        @(negedge sys_clk);
        sig_in = 1'b0;
        int_en = 1'b1;
        expect_irq(1'b0);

        @(negedge sys_clk);
        sig_in = 1'b1;
        expect_irq(1'b1);

        @(negedge sys_clk);
        sig_in = 1'b0;
        int_en = 1'b0;
        repeat (3) expect_irq(1'b1);

        @(negedge sys_clk);
        int_clr = 1'b1;
        expect_irq(1'b0);

        $display("PASS: All interrupt generator tests");
        $finish;
    end

endmodule