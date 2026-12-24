module test;
  initial begin
    fork
      #5  $display("A");
      #10 $display("B");
      #15 $display("C");
    join_any
    disable fork;
    $display("Parent completed");
  end

endmodule

/* output:
5 ns : A
5 ns : Parent completed
*/
