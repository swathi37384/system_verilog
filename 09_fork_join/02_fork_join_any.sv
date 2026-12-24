module fork_join_any;

  initial begin
    fork
      #5  $display("Process 1");
      #10 $display("Process 2");
      #15 $display("Process 3");
    join_any
    $display("Parent process continues");
  end

endmodule

/* output:
5 ns:Process 1
5 ns:Parent process continues
10 ns:Process 2
15 ns:Process 3
*/
