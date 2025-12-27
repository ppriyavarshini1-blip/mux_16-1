module mux4(i0,i1,i2,i3,s0,s1,w1);
input i0,i1,i2,i3,s0,s1;
output w1;
wire a,b,c,d;
and (a,~s0,~s1,i0);
and (b,~s0,s1,i1);
and (c,s0,~s1,i2);
and (d,s0,s1,i3);
or (w1,a,b,c,d);
endmodule

module mux2(w1,w2,s2,w5);
input w1,s2,w2;
output w5;
wire e,f;
and (e,~s2,w1);
and (f,s2,w2);
or (w5,e,f);
endmodule

module mux16(i0,i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,s0,s1,s2,s3,y);
input i0,i1,i2,i3,i4,i5,i6,i7,i8,i9,i10,i11,i12,i13,i14,i15,s0,s1,s2,s3;
output y;
wire w1,w2,w3,w4,w5,w6;
mux4 m1(i0,i1,i2,i3,s0,s1,w1);
mux4 m2(i4,i5,i6,i7,s0,s1,w2);
mux4 m3(i8,i9,i10,i11,s0,s1,w3);
mux4 m4(i12,i13,i14,i15,s0,s1,w4);
mux2 m5(w3,w4,s2,w5);
mux2 m6(w1,s2,s2,w6);
mux2 m7(w5,w6,s3,y);
endmodule
