//Write a constraint to avoid generating the same 4-variable value as any of the last 5 occurrences.
class sample;
  rand bit [3:0] data;
  bit [3:0] history[5];
  constraint c1 {
    foreach(history[i])
      data != history[i];
  }

  function void post_randomize();
    foreach(history[i])
      if(i < 4)
        history[i] = history[i+1];

    history[4] = data;
  endfunction

endclass

module tb;
  sample s;
  initial begin
    s = new();
    repeat(10) begin
      if(s.randomize())
        $display("data = %0d", s.data);
      else
        $display("Randomization failed");
    end
  end
endmodule

/* output:
data = 15
data = 13
data = 9
data = 10
data = 2
data = 5
data = 14
data = 11
data = 9
data = 1

*/
