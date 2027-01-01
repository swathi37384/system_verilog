`timescale 1ns/1ns 
class transaction;
  rand bit [3:0] data;
  
  covergroup cg;
    c1 :coverpoint data{
      bins low={[0:5]};
      bins  mid={[6:9]};
      bins high={[10:15]};
      ignore_bins reserved ={0,15};
    }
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
    repeat(10)begin
      assert(tr.randomize());
      tr.display();
    end
    
    $display("coverage=%0.2f%%",tr.cg.get_inst_coverage());
    $finish;
  end
endmodule

/*output:
data=0
data=8
data=5
data=7
data=12
data=15
data=10
data=14
data=0
data=8
coverage=100.00%
*/
