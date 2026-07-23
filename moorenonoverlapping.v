module seq1010 
                            ( 
                               // global signals 
                               input clk, 
                               input rst, 
     
                              // button for input 
                              input btn, 
      
                            // led for output 
                            output led 
                         ); 
     
                       // local parameters for states 
                       localparam [2:0] s0=0, s1=1, s2=2, s3=3, s4=4 ; 
     
                     // internal regs/wires declarations 
                    reg [2:0] PS, NS;     //PS-Present State, NS- Next State 
     
                  // reset cond. 
                   always@(posedge clk) 
                                                begin 
                                                         if(rst) 
                                                                 PS <= 3'b000; 
                                                          else 
                                                                 PS <= NS;     
                                                end 
       
                   always@(*) 
                                        begin 
                                                    // store the state 
                                                          NS = PS; 
        
 
                                                  // State Machine 
                                                      case(PS) 
                                                                    s0: NS <= btn ? s1:s0 ; 
                                                                    s1: NS <= btn ? s1:s2 ; 
                                                                    s2: NS <= btn ? s3:s0 ; 
                                                                    s3: NS <= btn ? s1:s4 ; 
                                                                    s4: NS <= btn ? s1:s0 ;   //non overlapping 
                                                              
                                                endcase        
                                          end 
            
                        assign led = (PS == s4) ? 1:0 ;           
     
endmodule

// testbench :

module seq1010_tb; 
 
       // internal regs/wires 
       reg clk, rst, btn; 
       wire led; 
        
       always 
            #5 clk = ~clk; 
             
       initial begin 
               clk = 0; 
               rst = 1; 
               btn = 0; 
                
           #20 rst = 0; 
            
           #10 btn = 1; 
           #10 btn = 0; 
           #10 btn = 1; 
           #10 btn = 0; 
           #10 btn = 1; 
           #10 btn = 0; 
           #10 btn = 0; 
           #10 btn = 1; 
           #10 btn = 0; 
           #10 btn = 1; 
           #10 btn = 0; 
           #10 btn = 1; 
            
           #40 $stop; 
       end   
        
       // Instantiation 
       seq1010 uut(.clk(clk), .rst(rst), .btn(btn), .led(led)); 
              
endmodule 
