function x = bissection(f, x1, x2, N, epsilon);
    
    xm = (x1 + x2)/2;
    x = xm; 
    Erel = abs(x2 - x1)/(2*abs(xm));
    n = 1;

    while (Erel>epsilon) &&(n <N)
          if f(x1)*f(xm)<0
              x2=xm;
          else
              if f(x2)*f(xm)<0
                 x1=xm;
              else
                  x1=xm;
                  x2=xm;
              end
          end

          xm=(x1+x2)/2;
          x(end+1) = xm;
          Erel=abs(x1-x2)/2/abs(xm);
          n=n+1;
end
  


