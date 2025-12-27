module mux16_tb();
reg i0,i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,s0,s1,s2,s3;
wire y;
mux16 DUT(i0,i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,s0,s1,s2,s3,y);
initial begin 
    $dumpfile("dump.vcd");
    $dumpvars;
    $monitor("i=%b,s0=%b,s1=%b,s2=%b,s3=%b,y=%d",i0,i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,s0,s1,s2,s3,y);
end
initial begin 
    i0=0;
    i1=1;
    i2=1;
    i3=1;
    i4=1;
    i5=0;
    i6=0;
    i7=1;
    i8=0;
    i9=1;
    i10=2;
    i11=0;
    i12=0;
    i13=0;
    i14=1;
    i15=0;
    s0=1;
    s1=1;
    s2=1;
    s3=1;
end
endmodule