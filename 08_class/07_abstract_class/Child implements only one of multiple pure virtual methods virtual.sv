virtual class parent;

  pure virtual function void display();
  pure virtual function void calculate();

endclass


class child extends parent;
  function void display();
    $display("Display method");
  endfunction

endclass

module tb;
  child c;
  initial begin
    c = new();  // Compilation error
  end

endmodule

    /* Question: Why is object creation not allowed?

Answer: The child implements display() but does not implement calculate().
Even one unimplemented pure virtual method is enough to keep the child abstract */
