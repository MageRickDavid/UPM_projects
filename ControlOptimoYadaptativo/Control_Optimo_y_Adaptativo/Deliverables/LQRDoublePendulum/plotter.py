import matplotlib
matplotlib.use("Agg")  # Non-interactive backend; no GUI required
import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

# Load simulation data
file_path = Path("plottingVariables.csv")
df = pd.read_csv(file_path)

# Output directory
output_dir = Path("plots")
output_dir.mkdir(exist_ok=True)

# LaTeX-like publication style
plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["Computer Modern Roman", "CMU Serif", "DejaVu Serif"],
    "mathtext.fontset": "cm",
    "font.size": 11,
    "axes.labelsize": 12,
    "axes.titlesize": 12,
    "legend.fontsize": 10,
    "xtick.labelsize": 10,
    "ytick.labelsize": 10,
    "lines.linewidth": 1.5,
    "axes.linewidth": 0.8,
    "xtick.direction": "in",
    "ytick.direction": "in",
    "xtick.major.size": 4,
    "ytick.major.size": 4,
    "xtick.minor.visible": True,
    "ytick.minor.visible": True,
    "axes.grid": True,
    "grid.linestyle": ":",
    "grid.linewidth": 0.6,
    "grid.alpha": 0.65,
    "savefig.bbox": "tight",
    "savefig.dpi": 300,
    "ps.fonttype": 42,
    "pdf.fonttype": 42,
})

time = df["time"]

variables = {
    "Input force": (
        "controller.F",
        r"$F$ (N)",
        r"Input Force vs. Time",
    ),
    "Displacement": (
        "controller.x",
        r"$X$ (m)",
        r"Displacement vs. Time",
    ),
    "Angular Displacement": (
        "controller.theta1",
        r"$\theta_{1}$ (rad)",
        r"Angular displacement vs. Time",
    ),
    "Angular Displacement2": (
            "controller.theta2",
            r"$\theta_{2}$ (rad)",
            r"Angular displacement vs. Time",
        ),
    "Noise": (
        "NoiseForce",
        r"F_{noise} (N)",
        r"Disturbance Force vs. Time",
    ),
}

for filename, (column, ylabel, title) in variables.items():
    fig, ax = plt.subplots(figsize=(6.4, 3.8))

    ax.plot(time, df[column], color="blue")

    ax.set_xlabel(r"Time (s)")
    ax.set_ylabel(ylabel)
    ax.set_title(title)

    ax.minorticks_on()
    ax.grid(which="major", linestyle=":", linewidth=0.6, alpha=0.7)
    ax.grid(which="minor", linestyle=":", linewidth=0.35, alpha=0.35)

    # Clean publication-style frame
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)

    fig.tight_layout()

    fig.savefig(output_dir / f"{filename}.eps", format="eps")
    fig.savefig(output_dir / f"{filename}.png", dpi=300)

    plt.close(fig)

print(f"Publication-style plots saved to: {output_dir.resolve()}")


# Superpose controller force and noise force
fig, ax = plt.subplots(figsize=(6.4, 3.8))

ax.plot(
    time,
    df["NoiseForce"],
    color="red",
    linestyle="--",
    label=r"$F_{\mathrm{noise}}$"
)

ax.plot(
    time,
    df["controller.F"],
    color="blue",
    linestyle="-",
    label=r"$F$"
)

ax.set_xlabel(r"Time (s)")
ax.set_ylabel(r"Force (N)")
ax.set_title(r"Controller Force and Disturbance vs. Time")

ax.minorticks_on()
ax.grid(which="major", linestyle=":", linewidth=0.6, alpha=0.7)
ax.grid(which="minor", linestyle=":", linewidth=0.35, alpha=0.35)

ax.spines["top"].set_visible(False)
ax.spines["right"].set_visible(False)

ax.legend(frameon=False)
fig.tight_layout()

fig.savefig(output_dir / "Force_and_Noise.eps", format="eps")
fig.savefig(output_dir / "Force_and_Noise.png", dpi=300)

plt.close(fig)
