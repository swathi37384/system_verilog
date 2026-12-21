class address;
  int door_no;
endclass
class student;
  int id;
  int marks;
  address addr;
  
  function new();
    addr=new();
  endfunction
    
  function void copy(student s);
    this.id=s.id;
    this.marks=s.marks;
    this.addr=new();
    this.addr.door_no=s.addr.door_no;
    
  endfunction
endclass 

module tb;
  student s1,s2;
  
  initial begin
    s1=new();
    s1.id=100;
    s1.marks=90;
    s1.addr.door_no = 25;
    
    s2=new();
    s2.copy(s1);
    $display("Before changing");
    $display("s1: %0d %0d %0d", s1.id, s1.marks,s1.addr.door_no);
    $display("s2: %0d %0d %0d", s2.id, s2.marks,s2.addr.door_no);
    
    s2.marks =50;
    s2.addr.door_no=40;
       $display("After changing");
    $display("s1: %0d %0d %0d", s1.id, s1.marks,s1.addr.door_no);
    $display("s2: %0d %0d %0d", s2.id, s2.marks,s2.addr.door_no);

  end
  
endmodule

/* output:
Before changing
s1: 100 90 25
s2: 100 90 25
After changing
s1: 100 90 25
s2: 100 50 40
*/
