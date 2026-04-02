module identify_hexadecimal(
    input [3:0] sensors,

    output hex_0, hex_1, hex_2, hex_3, hex_4, hex_5, hex_6, hex_7, hex_8, hex_9, // hexadecimal numbers
    output hex_A, hex_B, hex_C, hex_D, hex_E, hex_F										// hexadecimal letters
);

    wire not_0, not_1, not_2, not_3;

    not(not_3, sensors[3]);
    not(not_2, sensors[2]);
    not(not_1, sensors[1]);
    not(not_0, sensors[0]);
	 
    and(hex_0, not_3, not_2, not_1, not_0);							 // 0000
    and(hex_1, not_3, not_2, not_1, sensors[0]); 					 // 0001
    and(hex_2, not_3, not_2, sensors[1], not_0); 					 // 0010
    and(hex_3, not_3, not_2, sensors[1], sensors[0]);				 // 0011
    and(hex_4, not_3, sensors[2], not_1, not_0);					 // 0100
    and(hex_5, not_3, sensors[2], not_1, sensors[0]);			    // 0101
    and(hex_6, not_3, sensors[2], sensors[1], not_0);				 // 0110
    and(hex_7, not_3, sensors[2], sensors[1], sensors[0]);		 // 0111
    and(hex_8, sensors[3], not_2, not_1, not_0); 				    // 1000
    and(hex_9, sensors[3], not_2, not_1, sensors[0]); 			 // 1001
    and(hex_A, sensors[3], not_2, sensors[1], not_0);				 // 1010
    and(hex_B, sensors[3], not_2, sensors[1], sensors[0]);	    // 1011
    and(hex_C, sensors[3], sensors[2], not_1, not_0);				 // 1100
    and(hex_D, sensors[3], sensors[2], not_1, sensors[0]);      // 1101
    and(hex_E, sensors[3], sensors[2], sensors[1], not_0);      // 1110
    and(hex_F, sensors[3], sensors[2], sensors[1], sensors[0]); // 1111

endmodule
