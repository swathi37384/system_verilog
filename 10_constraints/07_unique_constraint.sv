class student;
  rand bit [3:0]a;
  rand bit [3:0] b;
  rand bit [3:0] c;
  
  constraint c1{ 
    unique {a,b,c}; // all 3 variables have unique values
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(8)begin
      e.randomize();
      $display("a=%0d b=%0d c=%0d",e.a,e.b,e.c);
    end
  end
endmodule

/*output:
a=0 b=9 c=11
a=8 b=3 c=0
a=5 b=6 c=9
a=7 b=5 c=6
a=12 b=4 c=13
a=15 b=14 c=3
a=10 b=15 c=1
a=14 b=11 c=12
*/
