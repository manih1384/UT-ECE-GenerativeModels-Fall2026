# Deep Generative Models — Coursework

Homework assignments, PyTorch implementations, and bilingual LaTeX reports (English and Persian) for the **Deep Generative Models** course at the **University of Tehran — School of Electrical and Computer Engineering** (Fall 2026), instructed by **Dr. Mostafa Tavasolipour**.

## Overview

| Assignment | Topics | Status | Materials |
| --- | --- | --- | --- |
| [HW1](HW1/) | Probabilistic Graphical Models (PGM) & Variational Autoencoders (VAE) | Completed | [Spec](HW1/DGM_HW1.pdf) · [Code](HW1/Code/HW1_Q2_VAE.ipynb) · [Report (EN)](HW1/Report/En/main.pdf) · [Report (FA)](HW1/Report/Fa/main.pdf) |
| [HW2](HW2/) | Normalizing Flows (Real NVP) & GAN / WGAN-GP | Completed | [Spec](HW2/DGM_HW2.pdf) · [Real NVP](HW2/code/HW2_Q1_RealNVP.ipynb) · [GAN](HW2/code/HW2_Q2_GAN.ipynb) · [Report (EN)](HW2/Report/En/main.pdf) · [Report Source (FA)](HW2/Report/Fa/main.tex) |
| [HW3](HW3/) | Energy-Based Models (EBM) & Differential Transformers | In Progress | [Spec](HW3/DGM_HW3.pdf) *(code & reports coming soon)* |
| HW4 | DDPM, DDIM & Score-Based Generative Models | Planned (Next Month) | *Upcoming* |

---

## Assignments

### HW1 — Probabilistic Graphical Models & Variational Autoencoders (`Completed`)

- **Question 1 — Probabilistic Graphical Models (Theory):** Causal DAG construction, Markov Blanket analysis, d-separation and conditional independence tests, explaining away, exact inference, and context-specific independence.
- **Question 2 — Variational Autoencoders (Theory & Implementation):** Conceptual analysis of VAEs, ELBO, the reparameterization trick, posterior collapse, and diagonal Gaussian posterior limitations. Implemented and compared four VAE latent priors—Standard Normal, Fixed 8-GMM Ring, Learnable 8-GMM, and Learnable 4-GMM—on a 20D synthetic 8-cluster dataset (`HW1/Code/HW1_Q2_VAE.ipynb`), evaluated via test MSE, valid sample rate, cluster coverage, 20D/2D $MMD^2$, and a comparative study with VampPrior.

### HW2 — Normalizing Flows & Generative Adversarial Networks (`Completed`)

- **Question 1 — Normalizing Flows & Real NVP (Theory & Implementation):** Chain rule for 1D invertible flows, inverse change-of-variables derivation, and Affine Coupling layer Jacobian triangularity. Implemented Real NVP in PyTorch (`HW2/code/HW2_Q1_RealNVP.ipynb`) on **Two Moons** (depth $K \in \{1, 2, 4, 8, 16\}$ and fixed vs. alternating mask ablations; baseline $K=8$ achieves `1.3501` test NLL) and a multi-scale architecture on **MNIST** (uniform dequantization, logit transform, squeeze/factor-out stages, ResNet coupling + `FlowBatchNorm2d`; achieves `1.5345` test BPD), along with temperature sampling ($T \in \{0.6, 0.8, 1.0\}$), latent interpolation, and a learning-rate ablation study.
- **Question 2 — GAN & WGAN-GP (Theory & Implementation):** Optimal discriminator derivation and Jensen–Shannon divergence equivalence, saturating vs. non-saturating generator loss gradients, mode collapse, and Wasserstein-1 distance. Implemented and compared Standard GAN (Non-Saturating vs. Saturating) and **WGAN-GP** ($n_{\text{critic}} = 3$, $\lambda = 10$) on **Fashion-MNIST** (`HW2/code/HW2_Q2_GAN.ipynb`).

### HW3 — Energy-Based Models & Transformers (`In Progress`)

> Currently being worked on — notebooks and full English/Persian reports will be added upon completion.

- **Question 1 — Energy-Based Models & Sampling:** Theoretical analysis of EBM maximum likelihood, rejection sampling, and Metropolis–Hastings detailed balance; convolutional EBM trained with Langevin dynamics on **Fashion-MNIST**, comparing Fresh Contrastive Divergence vs. Replay Buffer sampling, evaluated visually, via FID (`pytorch-fid`), and on Gaussian image denoising (pixel MAE).
- **Question 2 — Transformers & Differential Attention:** Autoregressive decoding, self-attention permutation invariance with positional encodings, and scaled dot-product variance; Byte-level BPE tokenizer and causal decoder (RoPE, RMSNorm, SwiGLU) comparing Standard Attention against **Differential Transformer** on multi-city ledger retrieval and attention-noise analysis.

### HW4 — Diffusion & Score-Based Generative Models (`Planned — Next Month`)

> Scheduled for next month — specifications, implementations, and reports will be uploaded once released and completed.

- **Denoising Diffusion Probabilistic Models (DDPM)**
- **Denoising Diffusion Implicit Models (DDIM)**
- **Score-Based Models**

---

## Repository Structure

```text
.
├── HW1/
│   ├── DGM_HW1.pdf
│   ├── Code/
│   │   ├── dataset.py
│   │   └── HW1_Q2_VAE.ipynb
│   └── Report/
│       ├── En/                 # English LaTeX source & main.pdf
│       └── Fa/                 # Persian LaTeX source & main.pdf
├── HW2/
│   ├── DGM_HW2.pdf
│   ├── code/
│   │   ├── HW2_Q1_RealNVP.ipynb
│   │   └── HW2_Q2_GAN.ipynb
│   └── Report/
│       ├── En/                 # English LaTeX source & main.pdf
│       └── Fa/                 # Persian LaTeX source
├── HW3/                        # In progress
│   └── DGM_HW3.pdf
├── HW4/                        # Planned for next month
└── .gitignore
```

## Tools & Libraries

- **Core ML / Deep Learning:** Python, PyTorch, Torchvision, NumPy, Scikit-learn, Matplotlib
- **Evaluation & Tokenization:** `pytorch-fid`, Hugging Face `tokenizers`, Jupyter Notebook
- **Typesetting:** LaTeX (`XeLaTeX`, `TikZ`, `xepersian` for Persian reports)

## Building Reports

Each completed assignment contains standalone LaTeX report sources under `Report/En/` (English) and `Report/Fa/` (Persian). To compile any report from its directory:

```bash
xelatex main.tex && xelatex main.tex
```

The root [`.gitignore`](.gitignore) excludes temporary LaTeX build artifacts, Python caches, and local environment files while retaining notebooks, LaTeX sources, and final reports.

## Author

**Seyed Mani Hosseini** — [github.com/manih1384](https://github.com/manih1384)
