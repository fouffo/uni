function [res] = tpose(A)
  res = zeros(size(A)(2), size(A)(1));
  for row = 1:size(res)(1)
    for column = 1:size(res)(2)
      res(row, column) = A(column, row);
    end
  end
end
