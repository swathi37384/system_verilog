module test;
  initial begin
    fork
      #5  $display("A");
      #10 $display("B");
      #15 $display("C");
    join_none
    $display("Parent started");
    wait fork;
    $display("All children completed");
  end

endmodule

/* output:
Parent started
A
B
C
All children completed
*/
