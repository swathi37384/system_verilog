class parent;

  function void display();
    $display("Parent display");
  endfunction

endclass

class child extends parent;

  function void display();

    $display("Child display");
  endfunction

endclass

module tb;

  child c1;
  parent p1;
  initial begin
    c1 = new();
    p1 = c1;
    p1.display(); //--> without virtual method resolved using handle name 
  end

endmodule

/* output:
Parent display
*/
