
module apb_top (
    input wire PCLK,
    input wire PRESETn,

    input wire start,
    input wire [7:0] addr,
    input wire [31:0] wdata,
    input wire write,

    output wire [31:0] read_data,
    output wire done
);

wire [7:0] PADDR;
wire [31:0] PWDATA;
wire PWRITE;
wire PSEL;
wire PENABLE;

wire [31:0] PRDATA;
wire PREADY;

apb_master u_master (
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .start(start),
    .addr(addr),
    .wdata(wdata),
    .write(write),
    .PRDATA(PRDATA),
    .PREADY(PREADY),
    .PADDR(PADDR),
    .PWDATA(PWDATA),
    .PWRITE(PWRITE),
    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .read_data(read_data),
    .done(done)
);

apb_slave u_slave (
    .PCLK(PCLK),
    .PRESETn(PRESETn),
    .PADDR(PADDR),
    .PWDATA(PWDATA),
    .PWRITE(PWRITE),
    .PSEL(PSEL),
    .PENABLE(PENABLE),
    .PRDATA(PRDATA),
    .PREADY(PREADY)
);

endmodule
