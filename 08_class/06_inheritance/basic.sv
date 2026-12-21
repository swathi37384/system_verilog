class parent;
  int a;
  int b;
  
  function void display();
    $display("a=%0d ,b=%0d",a,b);
  endfunction

endclass

class child extends parent;
  int c;
  
  function void show();
    $display("c=%0d",c);
  endfunction
  
endclass

module tb;
  child c1;
  
  initial begin
    c1=new();
    c1.a=10;
    c1.b=20;
    c1.c=30;
    c1.display();
    c1.show();
  end
endmodule


/* output:
a=10 ,b=20
c=30
*/
