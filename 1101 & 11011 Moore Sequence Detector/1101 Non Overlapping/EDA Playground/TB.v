
module tb;
  reg clk,rst,datain;
  wire dataout;
  integer i;
  moore_1101 dut(clk,rst,datain,dataout);
  
  always #5 clk =  ~clk;
  
  task reset_fsm;
  begin
    rst = 1;
    #10;
    rst = 0;
  end
  endtask

 
  task fixed_sequence;
    reg [6:0] pattern = 7'b1101101;
    begin
      for (i = 6; i >= 0; i = i - 1) begin
        @(posedge clk);
        datain = pattern[i];
        #10;
      end
    end
  endtask

 
  task random_sequence;
    integer j;
    begin
      for (j = 0; j < 20; j = j + 1) begin
        @(posedge clk);
        datain = $random%2; 
        #10;
      end
    end
  endtask

  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb);
    $monitor("time=%0t | datain=%b | dataout=%b", $time, datain, dataout);

 clk=1;
    
    reset_fsm();
    fixed_sequence();

    // Apply random sequence
    reset_fsm();
    random_sequence();

    #50;
    $finish;
  end

endmodule