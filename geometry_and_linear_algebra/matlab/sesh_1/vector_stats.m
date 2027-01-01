function [avg, len] = vector_stats(v) 
  sum = 0;
  len = 0;
  for scalar = v
    sum += sccalar;
    len++;
  end 
  avg = sum / len;
end
