class employee;
  int id;
  string name;
  function void display();
    $display("ID = %0d", id);
    $display("Name = %s", name);
  endfunction
endclass

module tb;
  employee e;
  initial begin
    e = new();
    e.id = 101;
    e.name = "Swathi";
    e.display();
  end

endmodule

/*output:
ID = 101
Name = Swathi
*/
