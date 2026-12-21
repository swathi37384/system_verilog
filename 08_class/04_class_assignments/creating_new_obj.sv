
class student;
  int marks;
endclass

module tb;
  student s1,s2;
  initial begin
  s1 = new();
  s1.marks = 90;

  s2 = new();
  s2.marks = 50;

  s2.marks = 100;

  $display("s1 = %0d", s1.marks);
  $display("s2 = %0d", s2.marks);
    
  end
endmodule

/* output:
s1 = 90
s2 = 100
*/
