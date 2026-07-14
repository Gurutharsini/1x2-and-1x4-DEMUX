module demux1x4(s0,s1,d,y);
  input s0,s1;
  input d;
  output [3:0]y;
  assign y[0]= (~s1&~s0&d);
  assign y[1]=(~s1&s0&d);
  assign y[2]=(s1&~s0&d);
  assign y[3]=(s1&s0&d);
endmodule