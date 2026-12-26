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
a=49 b=51
a=42 b=58
a=48 b=52
a=46 b=54
a=44 b=56
a=40 b=60
a=41 b=59
a=45 b=55
*/
