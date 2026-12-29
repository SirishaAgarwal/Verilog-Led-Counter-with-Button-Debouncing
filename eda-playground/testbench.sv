// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module testing();
  reg [1:0] button;
  wire [3:0] led1;
  
  led_counter test(
    .pmod(button), .led(led1)
  );
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, testing);
    $monitor("button0 = %b, button1 = %b, led = %b", button[0], button[1], led1);
  button = 2'b11;
  #10;
  button = 2'b00;
  #40;
  button = 2'b11;
  #40;
  button = 2'b01;
  #40;
  button = 2'b11;
  #40;
  button = 2'b01;
  #40;
  button = 2'b11;
  #40;
  button = 2'b01;
  #40;
  button = 2'b11;
  #40;
  button = 2'b01;
  #40;
  button = 2'b11;
  #40;
  button = 2'b01;
  #40;
    $finish;
  end
endmodule