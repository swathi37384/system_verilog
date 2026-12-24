//join_any does not kill remaining processes
module test;
  initial begin
    fork
      #5  $display("A");
      #10 $display("B");
      #15 $display("C");
    join_any
    #2 $display("Parent");
  end
endmodule

/* output:
5 ns  : A
7 ns  : Parent
10 ns : B
15 ns : C
*/
