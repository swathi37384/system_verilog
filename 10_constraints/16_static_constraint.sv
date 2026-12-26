class student;

  rand bit [7:0] value1;
  rand bit [7:0] value2;
  // Non-static constraint
  constraint c1 { value1 inside {[10:30]};}

  // Static constraint
  static constraint c2 {value2 inside {40,70,80};}
endclass

module tb;
  student item1, item2;
  initial begin
    item1 = new();
    item2 = new();

    item1.randomize();
    item2.randomize();

    $display("Before disabling");

    $display("item1: value1=%0d value2=%0d",
              item1.value1,item1.value2);

    $display("item2: value1=%0d value2=%0d",
              item2.value1,item2.value2);

    // Disable static constraint through item2
    item2.c2.constraint_mode(0);

    item1.randomize();
    item2.randomize();

    $display("After disabling");
    $display("item1: value1=%0d value2=%0d",
              item1.value1,item1.value2);
    $display("item2: value1=%0d value2=%0d",
              item2.value1,item2.value2);

  end

endmodule

/*output:
xcelium> run
Before disabling
item1: value1=26 value2=80
item2: value1=13 value2=40
After disabling
item1: value1=24 value2=163
item2: value1=23 value2=10
*/
