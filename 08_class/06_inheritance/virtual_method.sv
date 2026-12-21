class parent;

 virtual function void display();
    $display("Parent display");
  endfunction

endclass

class child extends parent;

  function void display();

    $display("Child display");
  endfunction

endclass

module tb;

  child c1;
  parent p1;
  initial begin
    c1 = new();
    p1 = c1;
    p1.display(); //--> with virtual method it sees the original object

  end

endmodule
