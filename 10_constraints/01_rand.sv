class student;
  rand bit [2:0]data;
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(8)begin
      e.randomize();
      $display("data=%0d",e.data);
    end
  end
endmodule

/* output:
data=0
data=0
data=5
data=7
data=4
data=7
data=2
data=6
*/
