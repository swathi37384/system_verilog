virtual class A;
  pure virtual function void display();
endclass

virtual class B extends A;
  function void display();
    $display("B display");
  endfunction
  pure virtual function void calculate();
endclass

class C extends B;
  function void calculate();
    $display("C calculate");
  endfunction
endclass

module tb;
  C c;
  initial begin
    c = new();
    c.display();
    c.calculate();
  end

endmodule

    /* output:
B display
C calculate 
    */
