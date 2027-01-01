`timescale 1ns/1ns 
class transaction;
  rand bit [3:0] data;
  
  covergroup cg;
    c1 :coverpoint data{
      bins valid={[0:10]};
      illegal_bins reserved ={[11:15]};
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
xmsim: *E,EILLVS: (File: ./testbench.sv, Line: 8):(Time: 0 FS + 0) Sampled value (12) for coverpoint (worklib.$unit_0x4ccdf83b::transaction::cg@2_1.c1) is an illegal value.
data=15
xmsim: *E,EILLVS: (File: ./testbench.sv, Line: 8):(Time: 0 FS + 0) Sampled value (15) for coverpoint (worklib.$unit_0x4ccdf83b::transaction::cg@2_1.c1) is an illegal value.
data=10
data=14
xmsim: *E,EILLVS: (File: ./testbench.sv, Line: 8):(Time: 0 FS + 0) Sampled value (14) for coverpoint (worklib.$unit_0x4ccdf83b::transaction::cg@2_1.c1) is an illegal value.
data=0
data=8
coverage=100.00%
Simulation complete via $finish(1) at time 0 FS + 0
./testbench.sv:33     $finish;
*/
