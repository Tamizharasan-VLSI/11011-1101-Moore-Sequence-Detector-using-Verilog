module tb;
  reg clk,rst,datain;
  wire dataout;
  
  moore_11011 dut (clk,rst,datain,dataout);
  
  always#5 clk = ~clk;
  
  task reset;
    begin
      rst = 1;
      #10;
      rst = 0;
    end
  endtask
  
  task sequence_(input [14:0] seq);
  integer i;
  begin
    for (i = 14; i >= 0; i = i - 1) begin
      datain = seq[i];
      @(posedge clk);
      #10;
    end
  end
endtask

  
  task random;
    repeat(30)begin
    begin
      @(posedge clk);
      datain = $random % 2;
      #10;
    end
    end
  endtask
  
  initial begin
    $monitor("time = %0t,datain=%0b,dataout=%0b",$time,  datain,  dataout);
    $dumpfile("dump.vcd");
    $dumpvars(0,tb);
    
    clk = 1;
    reset();
   sequence_(15'b110110110110110);
    #10;
    reset();
    random();
    #10;$finish;
  end
endmodule



