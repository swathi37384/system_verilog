
class student;
  int marks;
endclass

module tb;
  student s1,s2;
  initial begin
    s1=new();
    s1.marks=10;
    s2=s1;
    
    $display("s1 marks=%0d",s1.marks);
    $display("s2 marks=%0d",s2.marks);
    
    //modifying using s2
        s2.marks=90;
    $display("s1 marks=%0d",s1.marks);
    $display("s2 marks=%0d",s2.marks);
    
  end
endmodule

/* output
s1 marks=10
s2 marks=10
s1 marks=90
s2 marks=90
*/
