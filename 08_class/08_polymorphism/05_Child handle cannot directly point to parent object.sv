class parent;
endclass

class child extends parent;
endclass

module tb;
  parent p;
  child c;

  initial begin
    p = new();
    c = p;
  end
endmodule

//compilation error
