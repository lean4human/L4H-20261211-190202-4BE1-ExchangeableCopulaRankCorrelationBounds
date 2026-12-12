# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kendall and Spearman rank bounds for exchangeable copulas

## Original statement

    The authors conjecture that every exchangeable bivariate copula satisfies the following bounds.
    $$
    L_{\mathrm{ex}}\bigl(\tau(A)\bigr)\le \rho(A)\le -\Phi\bigl(-\tau(A)\bigr).
    $$
    
    For each integer \(n\ge 2\), let \(k_n=-1+2/n\) and \(I_n=[k_n,k_{n-1}]\), where \(k_1=1\). The function \(\Phi\) equals \(-1\) at \(t=-1\) and equals \(\Phi_n(t)\) on \(I_n\).
    $$
    \Phi_n(t)
    =-1-\frac{4}{n^2}+\frac{3}{n}+\frac{3t}{n}
    -\frac{(n-2)(n-2+nt)^{3/2}}{\sqrt{2}\,n^2\sqrt{n-1}}.
    $$
    
    For each even integer \(n\ge 4\) and \(t\in I_n\), define the two expressions used in the even branch.
    $$
    \begin{aligned}
    B_n(t)&=\frac{3t}{n+1}-\frac{2+(n-1)n}{(n+1)^2}
     -\frac{(n-3)\bigl(n-1+(n+1)t\bigr)^{3/2}}{2(n+1)^2\sqrt{n-1}},\\
    D_n(t)&=\frac{3t}{n}-\frac{(n-2)^2+n}{n^2}
     -\frac{(n-4)(n-2+nt)^{3/2}}{2n^2\sqrt{n-2}}.
    \end{aligned}
    $$
    
    Set \(b=(3-2\sqrt{2})/2\). The lower bound is given by the following cases.
    $$
    L_{\mathrm{ex}}(t)=
    \begin{cases}
    -1 & t=-1,\\
    \Phi(t) & t\in I_n,\ n\ge 3\ \text{odd},\\
    \min\{B_n(t),D_n(t)\} & t\in I_n,\ n\ge 3\ \text{even},\\
    \dfrac{-1+6t-3t^{3/2}}{2} & 0\le t\le b,\\
    -\dfrac{4}{9}+t+\dfrac{(1+3t)^{3/2}}{18} & b\le t\le 1.
    \end{cases}
    $$
    
    At \(t=-1\), the universal bounds force \(\rho=-1\). The authors report that the proposed lower boundary is attained at every \(t\in[-1,1]\), which fixes the endpoint omitted from the printed cases.

## Source or original work

    Manuela Schreyer, Roland Paulin and Wolfgang Trutschnig, On the exact region determined by Kendall’s tau and Spearman’s rho. Conjecture C One in Section Six, printed page eighteen, of the arXiv version dated April twenty, twenty seventeen.

## Definitions and assumptions

    Let \(A\) be any bivariate copula and let \(\mu_A\) be its Borel probability measure on \([0,1]^2\). Both marginals of \(\mu_A\) are Lebesgue measure on \([0,1]\), and \(A(u,v)=\mu_A([0,u]\times[0,v])\). Assume \(A(u,v)=A(v,u)\) for every \(u,v\in[0,1]\). Define Kendall’s tau and Spearman’s rho by
    $$
    \tau(A)=4\int_{[0,1]^2} A(u,v)\,d\mu_A(u,v)-1,\qquad
    \rho(A)=12\int_{[0,1]^2}uv\,d\mu_A(u,v)-3.
    $$

## Source attribution

Authors: Manuela Schreyer, Roland Paulin, Wolfgang Trutschnig

Location: Section Six, printed page eighteen, Conjecture C One. The rank coefficients are defined on printed page two, the transpose on printed pages three and four, and the universal boundary function on printed pages eight and nine.

Schreyer, Paulin and Trutschnig posed the conjecture, proved the upper inequality for all bivariate copulas in Theorem Three dot Six, and reported attainment of the proposed lower curve for exchangeable copulas immediately after the list of conjectures.

Previous manuscript commit: `306996533976651607dd77d8ae0b4d32debe413e`

## 中文题面

作者猜想，每一个可交换二元 copula 都满足下列不等式。
$$
L_{\mathrm{ex}}\bigl(\tau(A)\bigr)\le \rho(A)\le -\Phi\bigl(-\tau(A)\bigr).
$$

对每个整数 \(n\ge 2\)，记 \(k_n=-1+2/n\) 和 \(I_n=[k_n,k_{n-1}]\)，其中 \(k_1=1\)。函数 \(\Phi\) 在 \(t=-1\) 时等于 \(-1\)，在 \(I_n\) 上等于 \(\Phi_n(t)\)。
$$
\Phi_n(t)
=-1-\frac{4}{n^2}+\frac{3}{n}+\frac{3t}{n}
-\frac{(n-2)(n-2+nt)^{3/2}}{\sqrt{2}\,n^2\sqrt{n-1}}.
$$

对于每个偶整数 \(n\ge 4\) 和 \(t\in I_n\)，偶数分支使用以下两个表达式。
$$
\begin{aligned}
B_n(t)&=\frac{3t}{n+1}-\frac{2+(n-1)n}{(n+1)^2}
 -\frac{(n-3)\bigl(n-1+(n+1)t\bigr)^{3/2}}{2(n+1)^2\sqrt{n-1}},\\
D_n(t)&=\frac{3t}{n}-\frac{(n-2)^2+n}{n^2}
 -\frac{(n-4)(n-2+nt)^{3/2}}{2n^2\sqrt{n-2}}.
\end{aligned}
$$

记 \(b=(3-2\sqrt{2})/2\)。分段下界如下。
$$
L_{\mathrm{ex}}(t)=
\begin{cases}
-1 & t=-1,\\
\Phi(t) & t\in I_n,\ n\ge 3\ \text{为奇数},\\
\min\{B_n(t),D_n(t)\} & t\in I_n,\ n\ge 3\ \text{为偶数},\\
\dfrac{-1+6t-3t^{3/2}}{2} & 0\le t\le b,\\
-\dfrac{4}{9}+t+\dfrac{(1+3t)^{3/2}}{18} & b\le t\le 1.
\end{cases}
$$

在 \(t=-1\) 时，全类界给出 \(\rho=-1\)。作者说明每个 \(t\in[-1,1]\) 都能达到所提下界，由此确定印刷分段表省略的端点。
