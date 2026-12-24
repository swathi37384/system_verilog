module fork_join;
initial begin
  fork
    begin
      #5 $display("A");
      #5 $display("B");
    end
    #7 $display("C");
  join
  $display("Done");
end
endmodule

/* output:
5 ns  : A
7 ns  : C
10 ns : B
10 ns : Done
*/
