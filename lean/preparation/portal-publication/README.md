# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does equality of ordinary negativities force zero remaining negativity for rank-two states?

## Original statement

    Let $\rho_{ABC}$ be a state of rank exactly two on three finite-dimensional quantum systems. If discarding $C$ preserves the ordinary negativity across the cut $A|BC$, must the reduced state on $AC$ have zero negativity? In symbols, is $$N_{A|BC}=N_{AB}\quad\Longrightarrow\quad N_{AC}=0$$ always true?

## Source or original work

    Yu Guo poses this conjecture at the end of the discussion of higher local dimensions. He proves the implication when the first two systems are qubits and gives a rank-three failure of the unrestricted implication.

## Definitions and assumptions

    The local dimensions $d_A,d_B,d_C$ are arbitrary positive integers. The density matrix $\rho_{ABC}$ on $\mathbb C^{d_A}\otimes\mathbb C^{d_B}\otimes\mathbb C^{d_C}$ is positive semidefinite with trace one. Write $\rho_{AB}=\operatorname{Tr}_C\rho_{ABC}$ and $\rho_{AC}=\operatorname{Tr}_B\rho_{ABC}$. For $R=BC,B,C$ use $$N_{A|R}=\frac{\|\rho_{AR}^{T_A}\|_1-1}{2}.$$ Here $T_A$ transposes the first tensor factor in the computational basis, and the trace norm is the sum of singular values with multiplicities. Write $N_{AB}=N_{A|B}$ and $N_{AC}=N_{A|C}$. The rank restriction applies only to the global state.
