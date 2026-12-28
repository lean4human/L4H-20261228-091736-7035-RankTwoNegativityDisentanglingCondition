# Does equality of ordinary negativities force zero remaining negativity for rank-two states?

## Original statement

Let $\rho_{ABC}$ be a state of rank exactly two on three finite-dimensional quantum systems. If discarding $C$ preserves the ordinary negativity across the cut $A|BC$, must the reduced state on $AC$ have zero negativity? In symbols, is $$N_{A|BC}=N_{AB}\quad\Longrightarrow\quad N_{AC}=0$$ always true?

## Source or original work

Yu Guo poses this conjecture at the end of the discussion of higher local dimensions. He proves the implication when the first two systems are qubits and gives a rank-three failure of the unrestricted implication.

## Definitions and assumptions

The local dimensions $d_A,d_B,d_C$ are arbitrary positive integers. The density matrix $\rho_{ABC}$ on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}\otimes\mathbb C^{d_C}$ is positive semidefinite with trace one. Write $\rho_{AB}=\operatorname{Tr}_C\rho_{ABC}$ and $\rho_{AC}=\operatorname{Tr}_B\rho_{ABC}$. For $R=BC,B,C$ use $$N_{A|R}=\frac{\|\rho_{AR}^{T_A}\|_1-1}{2}.$$ Here $T_A$ transposes the first tensor factor in the computational basis, and the trace norm is the sum of singular values with multiplicities. Write $N_{AB}=N_{A|B}$ and $N_{AC}=N_{A|C}$. The rank restriction applies only to the global state.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Appendix B.3. The rank-two disentangling conjecture in higher local dimensions

https://arxiv.org/pdf/2612.10176v1

Paper 6b322515c7d3ca8cc5de6f79 / 3 / ranktwo

SHA-256: 53f20a6dcd588e58d03c485d2e876a58d2e5ac8f19460b7c89fb72fe6d285333

Appendix B.3, page 8, unnumbered Conjecture immediately before Appendix C

Every rank-two state $\rho_{ABC}$ on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}\otimes\mathbb C^{d_C}$ with finite local dimensions satisfies $N_{A|BC}=N_{AB}\Rightarrow N_{AC}=0$.
