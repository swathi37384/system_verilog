class parent;

  function void display();
    $display("Parent display");
  endfunction

endclass

class child extends parent;

  function void display();
    super.display();
    $display("Child display");
  endfunction

endclass

module tb;
  child c1;
  initial begin
    c1 = new();
    c1.display();
  end

endmodule

/*output:
Parent display
Child display
*/
