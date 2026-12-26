class parent;
  rand bit [3:0] a;

  constraint c1 {
    a inside {[1:10]};
  }
endclass

class child extends parent;

  constraint c2 {                        //Constraints can also be inherited from parent classes.
    a inside {[5:15]};
  }

endclass

module tb;
  child e;

  initial begin
    e = new();

    if (!e.randomize())
      $display("Randomization failed");
    else
      $display("a = %0d",e.a);
  end
endmodule

/*output:
a = 6
*/
