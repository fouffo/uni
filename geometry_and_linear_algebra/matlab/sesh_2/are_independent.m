function [res] = are_independent(v1, v2)
  res = true;
  if size(v1) != size(v2) || size(v1)(2) != 1
    return
  end
  res = !(([1 1 1] * (orth(v1) == orth(v2))) == size(v2)(1));
end
