class student;
  rand bit [3:0]a;
  rand bit [3:0]b;
  
  constraint c1{ 
    a dist{
      1:=80,2:=20 };
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(10)begin
      e.randomize();
      $display("a=%0d b=%0d",e.a,e.b);
    end
  end
endmodule

/*output :
a=1 b=8
a=1 b=3
a=1 b=15
a=1 b=5
a=1 b=4
a=2 b=14
a=1 b=14
a=2 b=11
a=1 b=4
a=2 b=1
*/
