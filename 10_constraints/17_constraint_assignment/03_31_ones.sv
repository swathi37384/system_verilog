//Create a 61-bit variable constraint such that bits 0–31 are 1 and the remaining bits are 0.
class constraints;
  rand bit [60:0]data;
  
 /* constraint c1 { foreach(data[i])
    if(i<32)
      data[i]==1;
    else
      data[i]==0;}
  */
  constraint c2 { data[31:0]==32'hffffffff;
                 data[60:32]==29'b0;}
  
endclass

module tb;
  constraints c;
  initial begin
    c=new();
      c.randomize();
      $display("data=%b",c.data);
    
  end
endmodule
/* output:
data=0000000000000000000000000000011111111111111111111111111111111
*/
