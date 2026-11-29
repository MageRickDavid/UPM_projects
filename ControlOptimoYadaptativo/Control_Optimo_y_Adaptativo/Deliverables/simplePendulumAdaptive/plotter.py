import matplotlib
matplotlib.use("Agg")
import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

df = pd.read_csv("exportedVariables.csv")
out = Path("plots"); out.mkdir(exist_ok=True)

plt.rcParams.update({
    "text.usetex": True,
    "font.family": "serif",
    "font.serif": ["Computer Modern Roman", "CMU Serif", "DejaVu Serif"],
    "mathtext.fontset": "cm", "font.size": 11, "axes.labelsize": 12,
    "axes.titlesize": 12, "legend.fontsize": 10, "lines.linewidth": 1.5,
    "xtick.direction": "in", "ytick.direction": "in",
    "savefig.bbox": "tight", "ps.fonttype": 42,
})

t = df["time"]

T_L = 20.0  # time at which Delta L reaches 2 m

def mark_L(ax, label=True):
    ax.axvline(T_L, color="black", linestyle="-.", linewidth=1.3, zorder=5)
    if label:
        ax.text(T_L + 0.8, 0.97, r"$\Delta L = 2\,\mathrm{m}$", transform=ax.get_xaxis_transform(),
                ha="left", va="top", fontsize=10,
                bbox=dict(facecolor="white", edgecolor="none", pad=1.5), zorder=6)

def style(ax):
    ax.minorticks_on()
    ax.grid(which="major", linestyle=":", linewidth=0.6, alpha=0.7)
    ax.grid(which="minor", linestyle=":", linewidth=0.35, alpha=0.35)
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)

forces = {
    "u_ad": ("C.y", r"$u_{ad}$ (N)", r"Adaptive Control Force $u_{ad}$ vs. Time"),
    "u_lqr": ("lQRController.F", r"$u_{LQR}$ (N)", r"LQR Control Force $u_{LQR}$ vs. Time"),
    "F_noise": ("disturbance1.F_noise", r"$F_{\mathrm{noise}}$ (N)", r"Disturbance Force $F_{\mathrm{noise}}$ vs. Time"),
}
for name, (col, ylabel, title) in forces.items():
    fig, ax = plt.subplots(figsize=(6.4, 3.8))
    ax.plot(t, df[col], color="blue")
    ax.set_xlabel("Time (s)"); ax.set_ylabel(ylabel); ax.set_title(title)
    style(ax); fig.tight_layout()
    fig.savefig(out / f"{name}.eps", format="eps")
    fig.savefig(out / f"{name}.png", dpi=300)
    plt.close(fig)

fig, (a1, a2) = plt.subplots(2, 1, figsize=(6.4, 5.2), sharex=True)
a1.plot(t, df["yReal1.x"], color="blue")
a1.set_ylabel(r"$x$ (m)"); a1.set_title(r"Cart Position $x$ and Pendulum Angle $\theta$ vs. Time")
a2.plot(t, df["yReal1.theta"], color="red")
a2.set_ylabel(r"$\theta$ (rad)"); a2.set_xlabel("Time (s)")
style(a1); style(a2); mark_L(a1); mark_L(a2, label=False); fig.tight_layout()
fig.savefig(out / "x_theta.eps", format="eps")
fig.savefig(out / "x_theta.png", dpi=300)
plt.close(fig)
print("done")

# All three forces superposed
fig, ax = plt.subplots(figsize=(6.4, 3.8))
ax.plot(t, df["disturbance1.F_noise"], color="red", linestyle="--", label=r"$F_{\mathrm{noise}}$")
ax.plot(t, df["C.y"], color="green", linestyle="-", label=r"$u_{ad}$")
ax.plot(t, df["lQRController.F"], color="blue", linestyle="-", label=r"$u_{LQR}$")
ax.set_xlabel("Time (s)"); ax.set_ylabel("Force (N)")
ax.set_title(r"Control Forces and Disturbance vs. Time")

style(ax); mark_L(ax); ax.legend(frameon=True, framealpha=1.0, facecolor="white", edgecolor="0.6", fancybox=False, loc="lower right")
fig.tight_layout()
fig.savefig(out / "forces.eps", format="eps")
fig.savefig(out / "forces.png", dpi=300)
plt.close(fig)
