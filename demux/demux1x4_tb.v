module demux1x4_tb;
  reg d,s0,s1;
  wire [3:0]y;
  demux1x4 a1(.d(d),.s0(s0),.s1(s1),.y(y));
  initial
    begin
      $dumpfile("dump.vcd"); $dumpvars;
      s1=0;s0=0;d=1;
      #10 s1=0;s0=1;d=1;
      #10 s1=1;s0=0;d=1;
      #10 s1=1;s0=1;d=1;
      #10;
      $finish;
    end
  initial
    $monitor("s1=%b,s0=%b,d=%b,y=%b",s1,s0,d,y);
endmodule