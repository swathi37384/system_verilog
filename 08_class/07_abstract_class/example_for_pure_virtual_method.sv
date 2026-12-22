virtual class vehicle;

  pure virtual function void start();

endclass


class car extends vehicle;

  function void start();
    $display("Car starts using a key");
  endfunction

endclass


class bike extends vehicle;

  function void start();
    $display("Bike starts using a self starter");
  endfunction

endclass


class bus extends vehicle;

  function void start();
    $display("Bus starts using ignition");
  endfunction

endclass


module tb;

  car c;
  bike b;
  bus bs;

  initial begin

    c = new();
    b = new();
    bs = new();

    c.start();
    b.start();
    bs.start();

  end

endmodule

    /* output:
    Car starts using a key
Bike starts using a self starter
Bus starts using ignition
*/
