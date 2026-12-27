// Write a constraint to generate specific values: 25, 27, 30, 36, 40, 45.
class constraints;
  rand bit [7:0]data;
  
  constraint c1 { data inside {25,27,30,36,40,45}; }
  
endclass

module tb;
  constraints c;
  initial begin
    c=new();
    repeat(3) begin
      c.randomize();
      $display("data=%0d",c.data);
    end
  end
endmodule

/*output:
data=27
data=45
data=40
*/
