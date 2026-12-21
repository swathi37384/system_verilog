class sample;
  int a;
endclass

module tb;
  sample s1, s2, s3;

  initial begin
    s1 = new();
    s1.a = 10;
    s2 = s1;
    s3 = s2;
    s3.a = 30;
    s2 = new();
    s2.a = 50;

    $display("s1 = %0d", s1.a);
    $display("s2 = %0d", s2.a);
    $display("s3 = %0d", s3.a);
  end
endmodule

/*
output:
s1 = 30
s2 = 50
s3 = 30
*/
