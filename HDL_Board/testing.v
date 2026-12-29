// Code your testbench here
// or browse Examples
`timescale 1ms/1ps

module testing();
  reg [1:0] button;
  wire [3:0] led1;
  
  led_counter test(
    .pmod(button), .led(led1)
  );
  initial begin
  
    $monitor("button0 = %b, button1 = %b, led = %b", button[0], button[1], led1);
  button = 2'b11;
  #2;
  button = 2'b00;
  #2;
  button = 2'b11;
  #2;
  button = 2'b01;
  #2;
  button = 2'b11;
  #2;
  button = 2'b01;
  #2;
  button = 2'b11;
  #2;
  button = 2'b01;
  #2;
  button = 2'b11;
  #2;
  button = 2'b01;
  #2;
  button = 2'b11;
  #2;
  button = 2'b01;
  #2;
    $finish;
  end
endmodule