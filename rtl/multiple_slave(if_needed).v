
module apb_decoder (
    input  wire [11:0] PADDR,

    output reg PSEL0,
    output reg PSEL1,
    output reg PSEL2
);

always @(*) begin

    PSEL0 = 0;
    PSEL1 = 0;
    PSEL2 = 0;

    case (PADDR[11:8])

        4'h0: PSEL0 = 1'b1;  // GPIO
        4'h1: PSEL1 = 1'b1;  // UART
        4'h2: PSEL2 = 1'b1;  // TIMER

        default: begin
            PSEL0 = 0;
            PSEL1 = 0;
            PSEL2 = 0;
        end

    endcase

endmodule
