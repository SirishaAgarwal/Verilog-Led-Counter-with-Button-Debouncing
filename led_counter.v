`default_nettype none
`timescale 1ms/1ps

// Code your design here
module led_counter(input [1:0] pmod, output reg [3:0] led = 4'b0);
  reg clk = 1'b0;
  always #1
	clk = ~clk;
  wire rst;
  wire ledup;
  wire rst_clean;
  wire led_clean;
  assign rst = ~pmod[0];
  assign ledup = ~pmod[1];
  
  debouncer call_rst(
    .pb(rst), .clk(clk), .pb_clean(rst_clean)
  );
  debouncer call_led(
    .pb(ledup), .clk(clk), .pb_clean(led_clean)
  );
  
  always @(posedge led_clean, posedge rst_clean) begin
    if(rst_clean) begin
      led <= 4'b0; // assigns on rising edge, if have multiple
      //lines with <= everything gets assigned simutaneously on edge
    end else begin
      led <= led + 1'b1;
    end
  end
  
endmodule

module debouncer(input pb, clk, output reg pb_clean);
  localparam delay = 2;
  reg [16:0] counter;
  reg rst = 1'b1;
  
  always @(posedge clk) begin
    rst <= 1'b0;
    if(rst) begin
      counter <= 0;
      pb_clean <= 0;
    end else if(pb != pb_clean) begin
      if(counter == delay) begin
        pb_clean <= pb;
        counter <= 0;
      end else begin
      counter <= counter + 1;
      end 
    end else begin
      counter <= 0;
    end
  end
  
endmodule
      