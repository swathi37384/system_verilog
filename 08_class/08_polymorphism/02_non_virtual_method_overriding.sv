class parent;
  function void display();
    $display("Parent");
  endfunction
endclass

class child extends parent;
  function void display();
    $display("Child");
  endfunction
endclass

module tb;
  parent p;
  child  c;
  initial begin
    c = new();
    p=c;
    p.display();
  end
endmodule

// Without virtual in the parent, method selection depends on handle type.

/* output:
Parent
*/
