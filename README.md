<p align="center">
  <img src="assets/readme/hero.svg" alt="Giacomo Trinca Cintioli, PhD candidate in theoretical physics: disordered systems, statistical mechanics, optimisation" width="100%">
</p>

<p align="center">
  <a href="mailto:trincacintioli@gmail.com"><img alt="Email" src="https://img.shields.io/badge/email-trincacintioli%40gmail.com-9E3B2F?style=flat-square&logo=gmail&logoColor=white"></a>
  <a href="dist/cv-academic.pdf"><img alt="Academic CV" src="https://img.shields.io/badge/CV-academic-14181D?style=flat-square&logo=adobeacrobatreader&logoColor=white"></a>
  <a href="dist/cv-industry.pdf"><img alt="Industry resume" src="https://img.shields.io/badge/CV-industry-14181D?style=flat-square&logo=adobeacrobatreader&logoColor=white"></a>
  <a href="https://github.com/giacomotrinca"><img alt="GitHub" src="https://img.shields.io/badge/GitHub-giacomotrinca-14181D?style=flat-square&logo=github&logoColor=white"></a>
  <a href="https://www.linkedin.com/in/giacomo-trinca-cintioli-891a12135"><img alt="LinkedIn" src="https://img.shields.io/badge/LinkedIn-giacomo--trinca--cintioli-0A66C2?style=flat-square&logo=linkedin&logoColor=white"></a>
</p>

## Profile

<img src="assets/photo.jpg" width="118" align="right" alt="Portrait of Giacomo Trinca Cintioli">

I study combinatorial optimisation with methods from statistical mechanics. My PhD asks
which features of a vehicle-routing instance make it hard, using a parallel-tempering
sampler written in C++. Before that came random-laser models and research software at
CNR-Nanotec.

## Research

**Statistical mechanics of hard optimisation problems** · PhD, November 2023 to present · Sapienza University of Rome  
Supervisor: Prof. Federico Ricci-Tersenghi

A parallel-tempering sampler written in C++, applied directly to vehicle-routing
instances. I ask which structural features make an instance hard, rather than how large it
is, and compare instances of different structure.

**Dynamics of disordered statistical mechanics models for random lasers** · MSc thesis, 2022  
I studied how disorder and mode interaction shape random-laser emission, using CUDA
simulations of the dynamics of the statistical-mechanics models for these lasers.

**Simulation of the Ising Model with Kawasaki's Algorithm** · BSc thesis, 2017  
Simulated the two-dimensional Ising model under Kawasaki exchange dynamics, in C.

## Experience

**Research Fellow**, CNR-Nanotec, Lecce · December 2022 to December 2023  
Research software for the Lecce node of LifeWatch, a distributed eScience infrastructure for
biodiversity and ecosystem research (PNRR project CIR01_00028, LifeWatchPLUS).

- Monte Carlo and parallel-tempering samplers in PyTorch, with multiprocessing
- Parallelised MATLAB analysis, using the Parallel Computing and Curve Fitting toolboxes
- Dynamical systems in Mathematica; shell tooling for the node

**Curricular laboratory traineeship**, Sapienza University of Rome · February 2019 to September 2019  
Nanophotonics group.

- Optical measurements on GaAs sources designed to emit single photons on demand
- Bayesian inference on the photon statistics, in R and C/C++
- Data analysis in MATLAB

## Education

| Degree | Institution | Years |
|---|---|---|
| PhD in Physics, curriculum in Mathematical and Statistical Physics | Sapienza University of Rome, "Vito Volterra" Doctoral School | 2023 to present |
| MSc in Theoretical Physics, 107/110 | Sapienza University of Rome | 2017 to 2022 |
| BSc in Physics, 97/110 | Sapienza University of Rome | 2013 to 2017 |

## Skills

| | |
|---|---|
| **Programming** | Python, C/C++, Fortran, R, MATLAB, Mathematica, Bash, CUDA |
| **Scientific computing** | PyTorch, Monte Carlo simulation, parallel tempering, statistical inference, optimisation, dynamical systems |
| **Tools** | Linux, Git, LaTeX |
| **Languages** | Italian (native), English (CEFR B2) |

## Download

- [Academic CV](dist/cv-academic.pdf), two pages, for universities and research institutes
- [Industry resume](dist/cv-industry.pdf), one page, ATS-safe

Both are built from [`src/`](src/) with `./scripts/build.sh`. The text lives in one place;
each build changes only what its audience needs.
