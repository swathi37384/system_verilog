class student;
  rand bit [3:0]a;
  
  constraint c1{ 
    a dist{
      [1:5]:=80,
      [6:10]:/20};
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(10)begin
      e.randomize();
      $display("a=%0d ",e.a);
    end
  end
endmodule

/*output:
a=1 
a=4 
a=4 
a=4 
a=5 
a=4 
a=2 
a=4 
a=5 
a=2 
*/
