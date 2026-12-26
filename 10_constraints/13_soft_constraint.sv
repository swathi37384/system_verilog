class student;
  rand bit [4:0]a;
  constraint c1 { soft a==10;}        
endclass

module tb;
  student e;
  initial begin
    e=new();
      e.randomize() with {a==20;};
      $display("a=%0d ",e.a);
  end
endmodule

/*output:
a=20
*/

class student;
  rand bit [4:0]a;
  constraint c1 {  a==10;}        
endclass

module tb;
  student e;
  initial begin
    e=new();
    e.randomize() with { soft a==20;};
      $display("a=%0d ",e.a);
  end
endmodule

/*output:
a=10
*/
