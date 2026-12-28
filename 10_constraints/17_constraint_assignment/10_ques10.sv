//Write a constraint where a variable's range of 0–100 has 10% probability and 101–255 has 30% probability.

class sample;
  rand bit [7:0] data ;
  constraint c1 {
    data dist{ [0:100]:/10,
              [101:255] :/30
        };
  }
endclass

module tb;
  sample s;
  initial begin
    s = new();
    repeat(10)begin
      s.randomize();
      $display("data=%0d",s.data);
    end
  end
endmodule

/*output:
data=8
data=149
data=37
data=170
data=249
data=243
data=46
data=112
data=67
data=97
*/
