module uart_tx #(
    parameter CLK_FREQ  = 100_000_000,
    parameter BAUD_RATE = 9600
)(
    input wire clk,
    input wire rst_n,
    input wire load,
    input wire [7:0] data_tx,

    output reg tx
);

localparam BAUD_COUNT = CLK_FREQ / BAUD_RATE;

localparam IDLE     = 2'b00;
localparam LOAD     = 2'b01;
localparam TRANSMIT = 2'b10;
localparam STOP     = 2'b11;

reg [1:0] state;

reg [9:0] shift_reg;
reg [13:0] baud_tick;
reg [3:0] bit_count;

always @(posedge clk or negedge rst_n)
begin
    if (!rst_n)
    begin
        state      <= IDLE;
        tx         <= 1'b1;
        shift_reg  <= 10'b0;
        baud_tick  <= 0;
        bit_count  <= 0;
    end
    else
    begin
        case(state)

        IDLE:
        begin
            tx        <= 1'b1;
            baud_tick <= 0;
            bit_count <= 0;

            if(load)
                state <= LOAD;
        end

        LOAD:
        begin
            // {stop,data,start}
            shift_reg <= {1'b1, data_tx, 1'b0};
            state <= TRANSMIT;
        end

        TRANSMIT:
        begin
            if(baud_tick == BAUD_COUNT-1)
            begin
                baud_tick <= 0;

                tx <= shift_reg[0];
                shift_reg <= shift_reg >> 1;

                if(bit_count == 9)
                begin
                    bit_count <= 0;
                    state <= STOP;
                end
                else
                begin
                    bit_count <= bit_count + 1;
                end
            end
            else
            begin
                baud_tick <= baud_tick + 1;
            end
        end

        STOP:
        begin
            tx <= 1'b1;
            state <= IDLE;
        end

        default:
            state <= IDLE;

        endcase
    end
end

endmodule