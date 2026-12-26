class student;
  rand bit [3:0]a;
  rand bit [3:0]b;
  
  constraint c1{ 
    solve a before b;
    a inside {0,1,3};
    if(a==1)
      b==5;
    else
      b==10;
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(5)begin
      e.randomize();
      $display("a=%0d b=%0d",e.a,e.b);
    end
  end
endmodule

/* output:
a=1 b=5
a=3 b=10
a=1 b=5
a=1 b=5
a=1 b=5
*/
