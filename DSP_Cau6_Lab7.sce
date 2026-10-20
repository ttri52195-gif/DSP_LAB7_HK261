clc;clear;
function y=cconv_tt(x,h)
N=length(x);y=zeros(1,N);
for n=0:N-1
s=0;
for m=0:N-1
s=s+x(m+1)*h(modulo(n-m+N,N)+1);
end
y(n+1)=s;
end
endfunction
function y=cconv_dft(x,h)
y=real(ifft(fft(x).*fft(h)));
endfunction
g=[1 2 1 -1];h=[0 1/3 -1/3 1/3];
y1=cconv_tt(g,h)
y2=cconv_dft(g,h)
a=rand(1,8);b=rand(1,8);
z1=cconv_tt(a,b)
z2=cconv_dft(a,b)
sai_so=max(abs(z1-z2))