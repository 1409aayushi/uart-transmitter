`timescale 1ns/1ps

module uart_tx_tb;

reg clk;
reg rst_n;
reg load;
reg [7:0] data_tx;

wire tx;

uart_tx #(
    .CLK_FREQ(1000),
    .BAUD_RATE(10)
) DUT (
    .clk(clk),
    .rst_n(rst_n),
    .load(load),
    .data_tx(data_tx),
    .tx(tx)
);

always #5 clk = ~clk;

initial
begin
    $dumpfile("uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);

    clk = 0;
    rst_n = 0;
    load = 0;
    data_tx = 8'hA5;

    #20;
    rst_n = 1;

    #20;
    load = 1;

    #10;
    load = 0;

    #2000;

    $finish;
end

endmodule