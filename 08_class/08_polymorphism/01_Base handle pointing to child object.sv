class parent;
  virtual function void display();
    $display("parent");
  endfunction
endclass

class child extends parent;
  function void display();
    $display("child");
  endfunction
endclass

module tb;
  parent p;
  child c;
  initial begin
    c=new();
    p=c;
    p.display();
  end
endmodule

//Base handle + child object + virtual method = runtime polymorphism.

/* output:
child
*/
