module lab4_karpets (
    input wire x3, x2, x1,
    output wire f_ddnf,
    output wire f_dknf,
    output wire f_mdnf,
    output wire f_mknf
);

    // 1. PDNF (based on 1s: 011, 101, 111)
    assign f_ddnf = (~x3 & x2 & x1) | (x3 & ~x2 & x1) | (x3 & x2 & x1);

    // 2. PCNF (based on 0s: 000, 001, 010, 100, 110)
    assign f_dknf = (x3 | x2 | x1) & (x3 | x2 | ~x1) & 
                    (x3 | ~x2 | x1) & (~x3 | x2 | x1) & (~x3 | ~x2 | x1);

    // 3. Minimized DNF in NAND basis
    // Simplified: (x2 & x1) | (x3 & x1) -> NAND(NAND(x2,x1), NAND(x3,x1))
    wire n1 = ~(x2 & x1);
    wire n2 = ~(x3 & x1);
    assign f_mdnf = ~(n1 & n2);

    // 4. Minimized CNF in NOR basis
    // Simplified: x1 & (x2 | x3) -> NOR(NOR(x1,x1), NOR(x2,x3))
    wire nr1 = ~(x1 | x1);
    wire nr2 = ~(x2 | x3);
    assign f_mknf = ~(nr1 | nr2);

endmodule
