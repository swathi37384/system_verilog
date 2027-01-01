`timescale 1ns/1ns 
class transaction;
  rand bit [2:0] data;
  
  covergroup cg;
    c1 :coverpoint data;
  endgroup
  
 function new();
    cg = new();
  endfunction
  
  function void display();
    $display("data=%0d",data);
    cg.sample();
  endfunction
  
endclass

module tb;
  transaction tr;
  initial begin
    tr=new();
    repeat(8)begin
      assert(tr.randomize());
      tr.display();
    end
    
    $display("coverage=%0.2f%%",tr.cg.get_inst_coverage());
    $finish;
  end
endmodule

/*output:
data=0
data=0
data=5
data=7
data=4
data=7
data=2
data=6
coverage=75.00%
*/
