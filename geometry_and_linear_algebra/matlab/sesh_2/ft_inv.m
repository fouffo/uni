function [res] = ft_inv(A)
  det = det(A);
  a = A(1, 1) / det;
  b = A(1, 2) / -det;

  res = [a b; b a];
end
