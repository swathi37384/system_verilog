class employee;

  local int salary;
  function void set_salary(int s);
    salary = s;
  endfunction

  function int get_salary();
    return salary;
  endfunction

endclass

module tb;

  employee e;

  initial begin
    e = new();
    e.set_salary(50000);
    $display("Salary = %0d", e.get_salary());
    //e.salary = 60000; // ERROR: local variable
  end

endmodule

/*output:
Salary = 50000
*/
