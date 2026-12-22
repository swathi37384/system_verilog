virtual class parent;

  pure virtual function void display();

endclass


class child extends parent;

  function void show();
    $display("Child show");
  endfunction

endclass


module tb;

  child c;

  initial begin
    c = new();  // Compilation error
  end

endmodule

//Question: Why does this produce a compilation error?
    
//Answer: child has not implemented the inherited pure virtual method display(). Therefore, it remains abstract.
