function [res] = are_base(v1, v2, v3)
  res = (orth(v1) != orth(v2)) && (orth(v2) != orth(v3)) && (orth(v3) != orth(v1)) * [1 1 1];
end

