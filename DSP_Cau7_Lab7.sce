clc;clear;
function y=lconv_fft(x,h)
L=length(x)+length(h)-1;
xx=[x zeros(1,L-length(x))];
hh=[h zeros(1,L-length(h))];
y=real(ifft(fft(xx).*fft(hh)));
endfunction
x=[1 2 3 4 5];h=[1 -1 2];
y1=lconv_fft(x,h)
y2=conv(x,h)
a=rand(1,30);b=rand(1,17);
sai_so=max(abs(lconv_fft(a,b)-conv(a,b)))