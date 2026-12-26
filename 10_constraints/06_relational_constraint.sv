class student;
  randc bit [7:0]a;
  rand bit [7:0] b;
  
  constraint c1{ 
    a<b;
    a+b ==100;
    b>50;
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
a=47 b=53
a=46 b=54
a=20 b=80
a=0 b=100
a=17 b=83
a=17 b=83
a=16 b=84
a=8 b=92

*/
