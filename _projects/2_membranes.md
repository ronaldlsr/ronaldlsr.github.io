---
layout: page
title: Membrane permeability from molecular simulation
description: Free-energy calculations, GPU molecular dynamics and diffusion models of permeation through lipid membranes
importance: 2
related_publications: false
---

How fast a small molecule crosses a cell membrane depends on the lipid composition of the membrane as much as on the molecule itself. In my doctoral work at The Chinese University of Hong Kong, with Yi Wang, Jeffrey Comer and Christophe Chipot, I used molecular dynamics and free-energy methods to calculate membrane permeabilities from first principles.

- **Membrane composition and permeability.** We showed how lipid composition shapes permeability to drugs, and developed an affordable protocol for permeability calculations, applied to short-chain alcohols crossing pure-lipid bilayers and a model mammalian cell membrane.
- **Doublewide free-energy perturbation.** I implemented a doublewide free-energy perturbation scheme in NAMD, which roughly halves computational time compared with the conventional approach.
- **Fractional diffusion in permeation.** I studied fractional diffusivity models of membrane permeation, solved with a fractional Crank–Nicolson finite-difference scheme and a Bayesian inference scheme for estimating diffusivity.
- **Parallel and GPU computing.** I worked on molecular dynamics engines using Charm++ on clusters and GPU force-field evaluation across multiple GPU architectures.

**Publications:**

- C. H. Tse, J. Comer, Y. Wang, C. Chipot. [Link between Membrane Composition and Permeability to Drugs](https://doi.org/10.1021/acs.jctc.8b00272). *J. Chem. Theory Comput.* 14, 2895–2909.
- C. H. Tse, J. Comer, S. K. S. Chu, Y. Wang, C. Chipot. [Affordable Membrane Permeability Calculations: Permeation of Short-Chain Alcohols through Pure-Lipid Bilayers and a Mammalian Cell Membrane](https://doi.org/10.1021/acs.jctc.9b00022). *J. Chem. Theory Comput.* 15, 2913–2924.
