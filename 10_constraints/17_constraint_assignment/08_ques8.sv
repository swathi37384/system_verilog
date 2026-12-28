//Write a constraint to generate unique multiples of 3.
class sample;

  rand bit [7:0] data [10];

  constraint c1 {
    foreach(data[i])
    data[i] %3 ==0;
  }
  
/*  constraint c2 {  // for unique numbers
    foreach(data[i])
      foreach(data[j])
        if(i!=j)
          data[i]!=data[j];
  }
  */
    constraint c2 {
    unique {data};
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
0 120 81 234 219 135 171 177 237 69 
39 126 108 78 9 135 213 84 129 180 
129 156 138 78 9 183 171 75 18 189 
*/
