class student;
  randc bit [2:0]data;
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

/*output:
data=3
data=0
data=1
data=7
data=6
data=5
data=2
data=4
*/
