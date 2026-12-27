//Write a constraint to generate a 32-bit number where exactly one bit is high.
class constraints;
  rand bit [32:0]data;
  
  constraint c1{ $countones(data)==1; }
  
endclass

module tb;
  constraints c;
  initial begin
    c=new();
    repeat(3)begin
      c.randomize();
      $display("data=%b",c.data);
    end
  end
endmodule

/*output:
data=000000000000000010000000000000000
data=000000000000000000000001000000000
data=000000000000000000000100000000000
*/
