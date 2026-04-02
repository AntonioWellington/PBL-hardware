module display_decoder(
    input mode_normal,       // 00 → mostra letras + F
    input mode_diagnosis,    // 01 → mostra hex
    input mode_maintenance,  // 10 → mostra M
    input mode_emergency,    // 11 → mostra F
    // sinais de letras
    input L_letter,
    input N_letter,
    input G_letter,
    input T_letter,
    input I_letter,
    input H_letter,
    input A_letter,
    input C_letter,
    input M_letter,
    input F_letter,
    // sinais de hex
    input hex_0,
    input hex_1,
    input hex_2,
    input hex_3,
    input hex_4,
    input hex_5,
    input hex_6,
    input hex_7,
    input hex_8,
    input hex_9,
    input hex_A,
    input hex_B,
    input hex_C,
    input hex_D,
    input hex_E,
    input hex_F,

    output [6:0] segment    // segment[0] = a, ..., segment[6] = g
);

    // ------------------------
    // SEGMENTO 0 (a)
    // ------------------------
    wire normal_0_en, diag_0_en, man_0_en, emerg_0_en;
    wire normal_0, diag_0;
    
    // Letras modo normal + F
    or(normal_0, N_letter, G_letter, H_letter, A_letter, F_letter);
    and(normal_0_en, normal_0, mode_normal);
    
    // M → modo manutenção
    and(man_0_en, M_letter, mode_maintenance);
    
    // F → modo emergência
    and(emerg_0_en, F_letter, mode_emergency);
    
    // HEX modo diagnóstico
    or(diag_0, hex_0, hex_2, hex_3, hex_5, hex_6, hex_7, hex_8, hex_9, hex_A, hex_C, hex_E, hex_F);
    and(diag_0_en, diag_0, mode_diagnosis);
    
    or(segment[0], normal_0_en, diag_0_en, man_0_en, emerg_0_en, 1'b0);

    // ------------------------
    // SEGMENTO 1 (b)
    // ------------------------
    wire normal_1_en, diag_1_en, man_1_en, emerg_1_en;
    wire normal_1, diag_1;
    
    or(normal_1, N_letter, I_letter, H_letter, G_letter, A_letter, F_letter);
    and(normal_1_en, normal_1, mode_normal);
    
    and(man_1_en, M_letter, mode_maintenance);
    and(emerg_1_en, F_letter, mode_emergency);
    
    or(diag_1, hex_0, hex_1, hex_2, hex_3, hex_4, hex_7, hex_8, hex_9, hex_A, hex_D);
    and(diag_1_en, diag_1, mode_diagnosis);
    
    or(segment[1], normal_1_en, diag_1_en, man_1_en, emerg_1_en, 1'b0);

    // ------------------------
    // SEGMENTO 2 (c)
    // ------------------------
    wire normal_2_en, diag_2_en, man_2_en, emerg_2_en;
    wire normal_2, diag_2;
    
    or(normal_2, N_letter, I_letter, M_letter, H_letter, G_letter, A_letter, F_letter);
    and(normal_2_en, normal_2, mode_normal);
    
    and(man_2_en, M_letter, mode_maintenance);
    and(emerg_2_en, F_letter, mode_emergency);
    
    or(diag_2, hex_0, hex_1, hex_3, hex_4, hex_5, hex_6, hex_7, hex_8, hex_9, hex_A, hex_B, hex_C, hex_D, hex_E, hex_F);
    and(diag_2_en, diag_2, mode_diagnosis);
    
    or(segment[2], normal_2_en, diag_2_en, man_2_en, emerg_2_en, 1'b0);

    // ------------------------
    // SEGMENTO 3 (d)
    // ------------------------
    wire normal_3_en, diag_3_en, man_3_en, emerg_3_en;
    wire normal_3, diag_3;
    
    or(normal_3, L_letter, T_letter, C_letter, G_letter, F_letter);
    and(normal_3_en, normal_3, mode_normal);
    
    and(man_3_en, M_letter, mode_maintenance);
    and(emerg_3_en, F_letter, mode_emergency);
    
    or(diag_3, hex_0, hex_2, hex_3, hex_5, hex_6, hex_8, hex_9, hex_B, hex_C, hex_D);
    and(diag_3_en, diag_3, mode_diagnosis);
    
    or(segment[3], normal_3_en, diag_3_en, man_3_en, emerg_3_en, 1'b0);

    // ------------------------
    // SEGMENTO 4 (e)
    // ------------------------
    wire normal_4_en, diag_4_en, man_4_en, emerg_4_en;
    wire normal_4, diag_4;
    
    or(normal_4, L_letter, N_letter, M_letter, T_letter, H_letter, C_letter, A_letter, F_letter);
    and(normal_4_en, normal_4, mode_normal);
    
    and(man_4_en, M_letter, mode_maintenance);
    and(emerg_4_en, F_letter, mode_emergency);
    
    or(diag_4, hex_0, hex_2, hex_6, hex_8, hex_C, hex_E);
    and(diag_4_en, diag_4, mode_diagnosis);
    
    or(segment[4], normal_4_en, diag_4_en, man_4_en, emerg_4_en, 1'b0);

    // ------------------------
    // SEGMENTO 5 (f)
    // ------------------------
    wire normal_5_en, diag_5_en, man_5_en, emerg_5_en;
    wire normal_5, diag_5;
    
    or(normal_5, L_letter, N_letter, T_letter, H_letter, C_letter, G_letter, A_letter, F_letter);
    and(normal_5_en, normal_5, mode_normal);
    
    and(man_5_en, M_letter, mode_maintenance);
    and(emerg_5_en, F_letter, mode_emergency);
    
    or(diag_5, hex_0, hex_4, hex_5, hex_6, hex_8, hex_9, hex_A, hex_B, hex_C, hex_D, hex_E, hex_F);
    and(diag_5_en, diag_5, mode_diagnosis);
    
    or(segment[5], normal_5_en, diag_5_en, man_5_en, emerg_5_en, 1'b0);

    // ------------------------
    // SEGMENTO 6 (g)
    // ------------------------
    wire normal_6_en, diag_6_en, man_6_en, emerg_6_en;
    wire normal_6, diag_6;
    
    or(normal_6, T_letter, H_letter, G_letter, A_letter, F_letter);
    and(normal_6_en, normal_6, mode_normal);
    
    and(man_6_en, M_letter, mode_maintenance);
    and(emerg_6_en, F_letter, mode_emergency);
    
    or(diag_6, hex_2, hex_3, hex_4, hex_5, hex_6, hex_8, hex_9, hex_A, hex_B, hex_D, hex_E, hex_F);
    and(diag_6_en, diag_6, mode_diagnosis);
    
    or(segment[6], normal_6_en, diag_6_en, man_6_en, emerg_6_en, 1'b0);

endmodule