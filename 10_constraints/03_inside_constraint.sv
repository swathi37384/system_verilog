class student;
  randc bit [3:0]data;
  
  constraint c1{ data inside {[5:10]};
               }
  constraint c2 { data inside {6,8,10};
                }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(8)begin
      e.randomize();
      $display("data=%0d",e.data);
    end
  end
endmodule

/*output:
data=8
data=6
data=10
data=6
data=10
data=8
data=6
data=8
*/
