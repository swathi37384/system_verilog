class student;
  int id;
endclass

module tb;
  student s1, s2;

  initial begin
    s1 = new();
    s1.id = 100;
    s2 = s1;
    s1 = null;

    $display("s2.id = %0d", s2.id);

    if (s1 == null)
      $display("s1 is NULL");
  end
endmodule

/* output:
s2.id = 100
s1 is NULL
*/
