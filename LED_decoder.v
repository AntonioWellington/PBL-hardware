module LED_decoder(
    input [3:0] sensors,

    // MODOS JÁ DECODIFICADOS
    input mode_normal,
    input mode_diagnosis,
    input mode_maintenance,
    input mode_emergency,
    // LETRAS
    input L, N, G, T, I, H, A, C, Mw, F,
    output [3:0] LED
);

    // NORMAL LED
    wire [3:0] LED_normal;

    or(LED_normal[3], L, G, T);    // WARNING
    or(LED_normal[2], I, H);		  // INVASION
    or(LED_normal[1], G, A, C, F); // DANGER
  
    // DIAGNOSTIC LED (binary)
    wire [3:0] LED_diag;

    buf(LED_diag[3], sensors[3]);
    buf(LED_diag[2], sensors[2]);
    buf(LED_diag[1], sensors[1]);
    buf(LED_diag[0], sensors[0]);
	
    /*wire LED_maintenance_3;
    wire LED_emergency_2;
		
    and(LED_maintenance_3, mode_maintenance, 1'b1); // LED[3]
    and(LED_emergency_2, mode_emergency, 1'b1); 	 // LED[2]*/


    // NORMAL
    wire normal_0, normal_1, normal_2, normal_3;

    and(normal_0, LED_normal[3], mode_normal);
    and(normal_1, LED_normal[2], mode_normal);
    and(normal_2, LED_normal[1], mode_normal);
    and(normal_3, LED_normal[0], mode_normal);

    // DIAGNOSIS
    wire diag_0, diag_1, diag_2, diag_3;

    and(diag_0, LED_diag[3], mode_diagnosis);
    and(diag_1, LED_diag[2], mode_diagnosis);
    and(diag_2, LED_diag[1], mode_diagnosis);
    and(diag_3, LED_diag[0], mode_diagnosis);

    
    // OUTPUTS
	 or(LED[3], normal_0, diag_0);
	 or(LED[2], normal_1, diag_1);
    or(LED[1], normal_2, diag_2, mode_emergency);
    or(LED[0], normal_3, diag_3, mode_maintenance);

endmodule
