virtual class parent;
  
  pure virtual function void display(); // if not pure compilation error
    
endclass
    
    class child extends parent;
      
      function void display();
        $display("child display");
      endfunction
      
    endclass
    
    
    module tb;
      child c;
      initial begin
        c=new();     // p cannot be instantiated
        c.display();
      end
      
    endmodule

    /* output:
    child display
    */
