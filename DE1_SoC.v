module DE1_SoC (
  input wire [3:0] KEY_N,
  output wire [9:0] LEDR
);
led_counter counter (
    .pmod(KEY_N[1:0]),
	.led(LEDR[3:0])
);
	assign LEDR[9:4] = 6'b0;
endmodule