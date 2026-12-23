class parent;
  local int data;
  function void set_data();
    data = 100;
  endfunction

  function void display();
    $display("Data = %0d", data);
  endfunction

endclass

class child extends parent;
  function void show();
    // data = 200; // ERROR: local variable
  endfunction

endclass

module tb;
  parent p;
  initial begin
    p = new();
    p.set_data();
    p.display();
    // p.data = 200; // ERROR: local variable

  end

endmodule

/* output:
Data = 100
*/
