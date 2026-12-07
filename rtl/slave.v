
module apb_slave (
    input wire PCLK,
    input wire PRESETn,

    input wire [7:0] PADDR,
    input wire [31:0] PWDATA,
    input wire PWRITE,
    input wire PSEL,
    input wire PENABLE,

    output reg [31:0] PRDATA,
    output wire PREADY
);

reg [31:0] mem [0:3];

wire transfer;

assign transfer = PSEL && PENABLE;
assign PREADY = 1'b1;

// Write operation
integer i;

always @(posedge PCLK or negedge PRESETn) begin

    if (!PRESETn) begin
        for (i = 0; i < 4; i = i + 1)
            mem[i] <= 32'b0;
    end

    else if (transfer && PWRITE) begin
        case (PADDR)
            8'h00: mem[0] <= PWDATA;
            8'h04: mem[1] <= PWDATA;
            8'h08: mem[2] <= PWDATA;
            8'h0C: mem[3] <= PWDATA;
            default: ;
        endcase
    end
end

// Read operation
always @(*) begin

    PRDATA = 32'b0;

    if (transfer && !PWRITE) begin
        case (PADDR)
            8'h00: PRDATA = mem[0];
            8'h04: PRDATA = mem[1];
            8'h08: PRDATA = mem[2];
            8'h0C: PRDATA = mem[3];
            default: PRDATA = 32'b0;
        endcase
    end
end

endmodule
