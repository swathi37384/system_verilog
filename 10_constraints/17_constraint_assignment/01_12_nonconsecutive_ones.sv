//Write a constraint for a 32-bit variable such that exactly 12 non-consecutive 1's are generated. 
class constraints;
  rand bit [31:0]data;
  
  constraint c1 { $countones(data)==12; }
  
  constraint c2 { foreach(data[i])
    if(i<31)
      !(data[i] && data[i+1]);
                }
endclass

module tb;
  constraints c;
  initial begin
    c=new();
    repeat(3) begin
      c.randomize();
      $display("data=%0b",c.data);
    end
  end
endmodule

/*output:
data=101010101000101001001001010001
data=1001010100100101010000101010100
data=10100100101000100101000101001010 
*/
