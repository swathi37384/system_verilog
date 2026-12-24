module fork_join;
  initial begin
    fork
      #5  $display("Process 1");
      #10 $display("Process 2");
      #15 $display("Process 3");
    join
    $display("All processes completed");
  end

endmodule

/* output:
5 ns  : Process 1
10 ns : Process 2
15 ns : Process 3
15 ns : All processes completed
*/
