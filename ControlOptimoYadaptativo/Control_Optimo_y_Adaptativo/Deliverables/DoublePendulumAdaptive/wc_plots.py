"""Figures for the choice of the L1 filter bandwidth wc (double pendulum)."""
import matplotlib
matplotlib.use("Agg")
import numpy as np, scipy.signal as sg, warnings
import matplotlib.pyplot as plt
from pathlib import Path
warnings.filterwarnings("ignore")
out = Path("plots"); out.mkdir(exist_ok=True)
plt.rcParams.update({"text.usetex": True, "font.family": "serif", "font.size": 11,
    "axes.labelsize": 12, "axes.titlesize": 12, "legend.fontsize": 9, "lines.linewidth": 1.5,
    "xtick.direction": "in", "ytick.direction": "in", "savefig.bbox": "tight", "ps.fonttype": 42})

# From matlab/computeDP_L1.m (same numbers as simulation.mo)
D = np.array([1, 24.488888, 226.459354, 994.683768, 2142.857683, 2124.400504, 845.34797])
Hn = [[3.16227766, 0.158113883, -217.1536069, -10.34064795, 2028.835128, 84.53479698],
      [7.846957343, 1.110736692, -568.2053823, -342.6085342, 4873.934794, 2028.835128],
      [-352.2578585, -3229.01957, -2087.608008, 16201.74311, 860.9911854, 0],
      [-24.61849162, -353.4887831, -1538.467751, -2007.105541, 407.1589713, 202.8835128],
      [411.1455709, 2733.55342, -8893.840391, -45464.22424, -1787.378753, 0],
      [70.65699704, 414.6784207, -2118.462567, -9124.888771, -132.5320186, 101.4417564]]
cmbm, T, wd, pmax = 24.4388884, 0.002, np.pi, 8.7051
wN = np.pi / T

def style(ax):
    ax.grid(which="major", linestyle=":", linewidth=0.6, alpha=0.7)
    ax.grid(which="minor", linestyle=":", linewidth=0.35, alpha=0.35)
    ax.spines["top"].set_visible(False); ax.spines["right"].set_visible(False)

# 1) |C(jw)| for each candidate
w = np.logspace(-1, 4, 600)
fig, ax = plt.subplots(figsize=(6.4, 3.8))
for wc in [10, 20, 40, 80, 160]:
    ax.semilogx(w, 20*np.log10(np.abs(wc/(1j*w + wc))), lw=2.2 if wc == 40 else 1.2,
                label=rf"$\omega_c={wc}$")
for x, lab in [(wd, r"$\omega_d$"), (pmax, r"$|p|_{\max}$"), (wN, r"$\pi/T$")]:
    ax.axvline(x, color="k", ls="--", lw=0.9)
    ax.text(x*1.08, -55, lab, fontsize=10)
ax.set_ylim(-60, 5); ax.set_xlabel(r"$\omega$ (rad/s)"); ax.set_ylabel(r"$|C(j\omega)|$ (dB)")
ax.set_title(r"Low-pass filter $C(s)=\omega_c/(s+\omega_c)$")
style(ax); ax.legend(loc="lower left", frameon=True, edgecolor="0.6", fancybox=False)
fig.tight_layout(); fig.savefig(out/"wc_filtro_C.eps"); fig.savefig(out/"wc_filtro_C.png", dpi=300); plt.close(fig)

# 2) sweep
def L1norm(wc, tend=150, dt=2e-3):
    t = np.arange(0, tend, dt); tot = 0
    for n in Hn:
        _, y = sg.impulse((np.polymul(n, [1, 0]), np.polymul(D, [1, wc])), T=t)
        tot += np.trapz(np.abs(y), t)
    return tot
wcs = np.logspace(np.log10(5), np.log10(400), 40)
leak = wd/np.sqrt(wd**2 + wcs**2)
att = 20*np.log10(wcs/np.sqrt(wN**2 + wcs**2))
hf = 20*np.log10(wcs/cmbm)
l1 = np.array([L1norm(x) for x in wcs])
fig, axs = plt.subplots(2, 2, figsize=(7.2, 5.6), sharex=True)
data = [(leak*100, r"Fuga (\%)", r"$|1-C(j\omega_d)|$"), (att, "dB", r"$|C(j\pi/T)|$"),
        (hf, "dB", r"$\omega_c/(c_m^Tb_m)$"), (l1, "", r"$\|G\|_{\mathcal{L}_1}$")]
for ax, (y, yl, ti) in zip(axs.flat, data):
    ax.semilogx(wcs, y, color="blue"); ax.axvline(40, color="red", ls="--", lw=1)
    ax.set_title(ti); ax.set_ylabel(yl); style(ax)
for ax in axs[1]: ax.set_xlabel(r"$\omega_c$ (rad/s)")
fig.tight_layout(); fig.savefig(out/"wc_barrido.eps"); fig.savefig(out/"wc_barrido.png", dpi=300); plt.close(fig)
print("done")
