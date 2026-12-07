
module apb_master (
    input wire PCLK,
    input wire PRESETn,

    input wire start,
    input wire [7:0] addr,
    input wire [31:0] wdata,
    input wire write,

    input wire [31:0] PRDATA,
    input wire PREADY,

    output reg [7:0] PADDR,
    output reg [31:0] PWDATA,
    output reg PWRITE,
    output reg PSEL,
    output reg PENABLE,

    output reg [31:0] read_data,
    output reg done
);

localparam IDLE   = 2'b00;
localparam SETUP  = 2'b01;
localparam ACCESS = 2'b10;

reg [1:0] state;

always @(posedge PCLK or negedge PRESETn) begin

    if (!PRESETn) begin
        state     <= IDLE;
        PADDR     <= 0;
        PWDATA    <= 0;
        PWRITE    <= 0;
        PSEL      <= 0;
        PENABLE   <= 0;
        read_data <= 0;
        done      <= 0;
    end

    else begin

        done <= 0;

        case (state)

            IDLE: begin
                PSEL    <= 0;
                PENABLE <= 0;

                if (start) begin
                    PADDR  <= addr;
                    PWDATA <= wdata;
                    PWRITE <= write;
                    PSEL   <= 1;
                    state  <= SETUP;
                end
            end

            SETUP: begin
                PENABLE <= 1;
                state   <= ACCESS;
            end

            ACCESS: begin
                if (PREADY) begin

                    if (!PWRITE)
                        read_data <= PRDATA;

                    PSEL    <= 0;
                    PENABLE <= 0;
                    done    <= 1;
                    state   <= IDLE;
                end
            end

            default: state <= IDLE;

        endcase
    end
end

endmodule
