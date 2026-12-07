
`timescale 1ns/1ps

module apb_tb;

    reg PCLK;
    reg PRESETn;

    reg start;
    reg [11:0] addr;
    reg [31:0] wdata;
    reg write;

    wire [31:0] read_data;
    wire done;

    // DUT: Design Under Test
    apb_top DUT (
        .PCLK(PCLK),
        .PRESETn(PRESETn),
        .start(start),
        .addr(addr),
        .wdata(wdata),
        .write(write),
        .read_data(read_data),
        .done(done)
    );

    // Clock generation: 10 ns period
    always #5 PCLK = ~PCLK;

    // APB transaction task
    task apb_transfer;
        input [11:0] address;
        input [31:0] data;
        input wr;

        begin
            @(negedge PCLK);

            addr  = address;
            wdata = data;
            write = wr;
            start = 1'b1;

            @(negedge PCLK);
            start = 1'b0;

            wait(done == 1'b1);

            @(negedge PCLK);

            if (wr)
                $display("WRITE: Address=%h Data=%h",
                         address, data);
            else
                $display("READ : Address=%h Data=%h",
                         address, read_data);
        end
    endtask

    initial begin

        PCLK   = 0;
        PRESETn = 0;

        start = 0;
        addr  = 0;
        wdata = 0;
        write = 0;

        // Reset
        #20;
        PRESETn = 1;

        $display("--------------------------------");
        $display(" APB MULTI SLAVE TEST STARTED");
        $display("--------------------------------");

        // GPIO: address range 0x000 - 0x0FF
        apb_transfer(12'h020, 32'h000000AA, 1);
        apb_transfer(12'h020, 32'h00000000, 0);

        // UART: address range 0x100 - 0x1FF
        apb_transfer(12'h120, 32'h000000BB, 1);
        apb_transfer(12'h120, 32'h00000000, 0);

        // TIMER: address range 0x200 - 0x2FF
        apb_transfer(12'h220, 32'h000000CC, 1);
        apb_transfer(12'h220, 32'h00000000, 0);

        $display("--------------------------------");
        $display(" APB TEST COMPLETED");
        $display("--------------------------------");

        #20;
        $finish;

    end

endmodule
