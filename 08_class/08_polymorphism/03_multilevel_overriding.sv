class A;
  virtual function void display();
    $display("A");
  endfunction
endclass

class B extends A;
  function void display();
    $display("B");
  endfunction
endclass

class C extends B;
  function void display();
    $display("C");
  endfunction
endclass

module tb;
  A a;
C c;
  initial begin
    c = new();
    a=c;
    a.display();
  end
endmodule

/*output:
C
*/
