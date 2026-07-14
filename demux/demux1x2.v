module demux1x2(input s,d,output y0,y1);
  assign y0=(~s&d);
  assign y1=(s&d);
endmodule