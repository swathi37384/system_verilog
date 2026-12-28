//Write a constraint to ensure that the sum of three consecutive numbers is even
class sample;
  rand bit [7:0] data [10];

  constraint c1 {
    foreach(data[i])
      if(i<8)
        (data[i]+data[i+1]+data[i+2])%2==0;
  }


endclass

module tb;

  sample s;

  initial begin
    s = new();
    repeat(3)begin
      s.randomize();
      foreach(s.data[i])
        $write("%0d ", s.data[i]);

      $display("");
    end

  end

endmodule

/*output:
24 102 112 202 118 96 230 2 54 46 
2 145 93 250 127 53 252 181 65 146 
16 16 192 166 4 84 190 214 226 10 
*/
