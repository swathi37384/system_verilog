class student;
  randc bit [3:0]a;
  rand bit [3:0] b;
  
  constraint c1{ 
    if(a>5)
      b==10;
    else
      b==2;
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(8)begin
      e.randomize();
      $display("a=%0d b=%0d",e.a,e.b);
    end
  end
endmodule

/*output:
a=3 b=2
a=8 b=10
a=6 b=10
a=12 b=10
a=2 b=2
a=14 b=10
a=11 b=10
a=15 b=10
*/
