//Write a constraint to generate a sequence where even numbers appear in odd positions.
class sample;
  rand bit [7:0] data[8];
  constraint c1 {
    foreach(data[i])
      if(i % 2 == 0)
        data[i] % 2 == 0;
    else
      data[i]%2==1;
  }
endclass
module tb;
  sample s;
  initial begin
    s = new();
    repeat(3) begin
      if(s.randomize()) begin
        foreach(s.data[i])
          $write("%0d ", s.data[i]);

        $display("");
      end
    end
  end

endmodule

/*output:
124 247 26 7 134 27 222 183 
244 55 98 157 64 109 150 209 
50 21 164 213 212 23 40 11 
*/
