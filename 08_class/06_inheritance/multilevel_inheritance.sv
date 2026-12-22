// Multilevel inheritance is an OOP concept in which a class inherits from another child class, forming a chain of inheritance

class A;
  int a;
  
  function new();
    $display("A constructor");
  endfunction
  
  function void display_A();
    $display("value of A=%0d",a);
  endfunction
  
endclass

class B extends A;
  int b;
  
   function new();
     $display("B constructor");
  endfunction
  
  function void display_B();
    $display("value of B=%0d",b);
  endfunction
  
endclass

class C extends B;
  int c;
  
   function new();
     $display("C constructor");
  endfunction
  
  function void display_C();
    $display("value of C=%0d",c);
  endfunction
  
endclass

module tb;
  C obj;
  
  initial begin
    obj=new(); //--> it implicitly calls the parent new constructor
    obj.a=10;
    obj.b=20;
    obj.c=30;
    
    obj.display_A();
    obj.display_B();
    obj.display_C();
  end
endmodule

/* output:
A constructor
B constructor
C constructor
value of A=10
value of B=20
value of C=30
*/
