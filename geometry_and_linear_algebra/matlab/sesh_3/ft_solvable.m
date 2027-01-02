function [res] = ft_solvable(B)
  A = [3 -3 1; 2 0 1; 1 1 1];
  return rank(A) == rank([A B])
end
