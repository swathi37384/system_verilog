class student;
  rand bit [7:0] arr[5];
  
  constraint c1{ 
    foreach(arr[i])
      arr[i] inside {[10:20]};
  }
                
endclass

module tb;
  student e;
  initial begin
    e=new();
    repeat(5)begin
      e.randomize();
      $display("arr=%p",e.arr);
    end
  end
endmodule

/* output:
arr='{'h10, 'ha, 'hb, 'h11, 'h11}
arr='{'hc, 'h12, 'h14, 'hd, 'he}
arr='{'hd, 'hc, 'ha, 'h13, 'hd}
arr='{'hb, 'h10, 'h10, 'hb, 'h12}
arr='{'h12, 'h13, 'hb, 'h12, 'h12}
*/
