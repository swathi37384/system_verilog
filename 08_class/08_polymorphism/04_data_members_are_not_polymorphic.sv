//Data members are not polymorphic because their access is resolved at compile time based on the handle's declared type,
//whereas virtual methods support runtime polymorphism based on the actual object type.
class parent;
  int data = 10;
endclass

class child extends parent;
  int data = 20;
endclass

module tb;

  parent p;
  child c;

  initial begin

    c = new();
    p = c;

    $display("Parent handle: %0d", p.data);
    $display("Child handle : %0d", c.data);

  end

endmodule

/* output:
Parent handle: 10
Child handle : 20
*/
