% C.1
function [prod] = prod(A, B)
  prod = zeros(size(A)(1), size(B)(2));
  if size(A)(2) != size(B)(1)
    return
  end
  n = size(A)(2);
  for row = 1:length(prod)
    for column = 1:length(prod(row, :))
      for i = 1:n
        prod(row, column) += A(row, i) * B(i, column);
      end
    end
  end
end

