class student;

  rand bit [3:0] a;
  rand bit [3:0] b;
  constraint c1 {
    a inside {[1:5]};
  }
  constraint c2 {
    b inside {[10:15]};
  }

endclass

module tb;
  student e;
  initial begin
    e = new();

    // First randomization
    e.randomize();
    $display("Before disabling: a=%0d b=%0d",e.a,e.b);

    // Disable constraint c2
    e.c2.constraint_mode(0);

    // Second randomization
    e.randomize();
    $display("After disabling c2: a=%0d b=%0d",e.a,e.b);
    
  end

  /*output:
  Before disabling: a=5 b=15
After disabling c2: a=1 b=3
*/

endmodule
