class parent;
  protected int data;
  function void set_data();
    data = 100;
  endfunction

  function void display();
    $display("Parent data = %0d", data);
  endfunction
endclass

class child extends parent;
  function void change_data();
    data = 200;
  endfunction

  function void display_child();
    $display("Child data = %0d", data);
  endfunction

endclass

module tb;
  child c;
  initial begin
    c = new();

    c.set_data();
    c.display();

    c.change_data();
    c.display_child();

    // c.data = 300; // ERROR: protected variable

  end
endmodule

  /* output:
  Parent data = 100
Child data = 200
*/
