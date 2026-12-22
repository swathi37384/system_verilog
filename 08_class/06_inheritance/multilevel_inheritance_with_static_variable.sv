class A;
  static int count = 0;
  function new();
    count++;
    $display("A constructor: count = %0d", count);
  endfunction
endclass

class B extends A;
  function new();
    //super.new();
    count++;
    $display("B constructor: count = %0d", count);
  endfunction
endclass

class C extends B;
  function new();
   // super.new();
    count++;
    $display("C constructor: count = %0d", count);
  endfunction
endclass

module tb;
  C c1, c2;
  initial begin
    c1 = new();
    $display("After c1 creation: count = %0d", A::count);

    c2 = new();
    $display("After c2 creation: count = %0d", A::count);
  end

endmodule

/*output:
A constructor: count = 1
B constructor: count = 2
C constructor: count = 3
After c1 creation: count = 3
A constructor: count = 4
B constructor: count = 5
C constructor: count = 6
After c2 creation: count = 6
*/
