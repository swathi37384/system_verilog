class parent;
  int a;
  function new();
    a = 100;
    $display("Parent constructor");
  endfunction
endclass

class child extends parent;
  int b;       
  function new();
    //super.new(); ---> here it call the parent new() implicitly we can also call explicitly using super.new()
    b = 200;
    $display("Child constructor");
  endfunction

endclass

module tb;
 child c1;
  initial begin
    c1 = new();
    $display("a = %0d", c1.a);
    $display("b = %0d", c1.b);
  end

endmodule

/* output:
Parent constructor
Child constructor
a = 100
b = 200
*/
