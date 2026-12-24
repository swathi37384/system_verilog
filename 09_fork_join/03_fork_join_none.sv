module fork_join_none;
  initial begin
    fork
      #5  $display("Process 1");
      #10 $display("Process 2");
      #15 $display("Process 3");
    join_none
    $display("Parent process continues");
  end

endmodule

/* output:
0 ns:Parent process continues
5 ns:Process 1
10 ns:Process 2
15 ns:Process 3
*/
