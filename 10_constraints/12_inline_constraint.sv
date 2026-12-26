class student;
  rand bit [4:0]a;
                
endclass

module tb;
  student e;
  initial begin
    e=new();
      e.randomize() with {a==20;};
      $display("a=%0d ",e.a);
  end
endmodule

/* output:
a=20;
*/
