//Write a constraint for a 16-bit variable such that no two consecutive 1's are generated.
class constraints;
  rand bit [15:0]data;
  
  constraint c1{ foreach(data[i])
    if(i<15)
      !(data[i]&& data[i+1]);
               }
  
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
data=0100101001010100
data=1010010001010101
data=0100000010010001
*/
