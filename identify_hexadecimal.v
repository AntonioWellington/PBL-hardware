module mode_decoder(
    input [1:0] M,
    output mode_normal,       // 00
    output mode_diagnosis,    // 01
    output mode_maintenance,  // 10
    output mode_emergency     // 11
);

    wire M0, M1;

    not(M1, M[1]);
    not(M0, M[0]);

    and(mode_normal, M1, M0);        // 00
    and(mode_diagnosis, M1, M[0]);   // 01
    and(mode_maintenance, M[1], M0); // 10
    and(mode_emergency, M[1], M[0]); // 11

endmodule