module moore_11011(
  input clk,rst,datain,
  output reg dataout);
  
  parameter s0 = 3'b000,
   s1 = 3'b001,
   s2 = 3'b010,
   s3 = 3'b011,
   s4 = 3'b100,
  s5 = 3'b101;
  
  reg [4:0] current_state,next_state;
  
  always@(posedge clk or posedge rst)begin
    if(rst)
      current_state = s0;
    else
      current_state=next_state;
  end
  
  always@(*)begin
    dataout=0;
    
    case(current_state)
      
      s0: begin  
        if(datain) //0
        next_state = s1;
        else
          next_state = s0;
      end
      
       s1: begin
         if(datain)    //1
        next_state = s2;
        else
          next_state = s0;
      end
      
       s2: begin     //11
         if(!datain)  
        next_state = s3;
        else
          next_state = s2;
      end
      
       s3: begin     //110
        if(datain)
        next_state = s4;
        else
          next_state = s0;
      end
      
      
      s4: begin        //1101
        if(datain)          
          next_state = s5;
        else
          next_state = s0;
      end
      
      
       s5: begin       //11011/1, 11011/0
         if(datain)   
        next_state = s2;
         else 
          next_state = s3;
      end
         endcase
  end
  
  always @(*) begin        //11011
    dataout = (current_state == s5);  // only in s5 output = 1
end
  
endmodule

