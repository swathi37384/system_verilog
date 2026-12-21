class parent;

  function void display();
    $display("Parent display");
  endfunction

endclass

class child extends parent;

  function void display();
    super.display(); //---> if super is not given then parent display does not printed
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
