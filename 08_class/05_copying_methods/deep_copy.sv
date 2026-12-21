class student;
  int id;
  int marks;
  
  function void copy(student s);
    this.id=s.id;
    this.marks=s.marks;
  endfunction
endclass 

module tb;
  student s1,s2;
  
  initial begin
    s1=new();
    s1.id=100;
    s1.marks=90;
    
    s2=new();
    s2.copy(s1);
    $display("Before changing");
    $display("s1: %0d %0d", s1.id, s1.marks);
    $display("s2: %0d %0d", s2.id, s2.marks);
    
    s2.marks =50;
    $display("After changing");
    $display("s1: %0d %0d", s1.id, s1.marks);
    $display("s2: %0d %0d", s2.id, s2.marks);
  end
  
endmodule

/* output:
Before changing
s1: 100 90
s2: 100 90
After changing
s1: 100 90
s2: 100 50
*/
