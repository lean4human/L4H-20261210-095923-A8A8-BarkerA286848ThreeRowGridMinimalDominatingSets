# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for minimal dominating sets in three-row grids

## Original statement

    Prove the following identity in the ring $\mathbb{Q}[[x]]$ of formal power series.
    
    $$\sum_{n\ge 1} a(n)x^n=P(x)Q(x)^{-1}.$$
    
    The inverse is taken in $\mathbb{Q}[[x]]$, where $Q(0)=1$ makes it well defined. The polynomials are
    
    $$
    \begin{aligned}
    P(x) &= x\bigl(2 + 3x - 2x^{2} - x^{3} + 4x^{4} \\
     &\quad {}+ 10x^{5} - 14x^{6} - 32x^{7} - 29x^{8} - 2x^{9} \\
     &\quad {}- 21x^{10} - 140x^{11} - 140x^{12} + 126x^{13} + 80x^{14} \\
     &\quad {}+ 127x^{15} + 143x^{16} + 695x^{17} + 401x^{18} + 462x^{19} \\
     &\quad {}+ 582x^{20} - 8x^{21} - 490x^{22} - 660x^{23} - 721x^{24} \\
     &\quad {}- 960x^{25} - 714x^{26} - 925x^{27} + 25x^{28} + 206x^{29} \\
     &\quad {}+ 255x^{30} + 494x^{31} + 155x^{32} + 443x^{33} - 118x^{34} \\
     &\quad {}+ 80x^{35} - 71x^{36} - 172x^{37} + 78x^{38} - 105x^{39} \\
     &\quad {}+ 79x^{40} + 7x^{41} - 28x^{42} + 33x^{43} - 7x^{44} \\
     &\quad {}- 4x^{45} + 3x^{46} - x^{47}\bigr).
    \end{aligned}
    $$
    
    $$
    \begin{aligned}
    Q(x) &= 1 - 2x - 2x^{2} - 4x^{3} + 8x^{4} \\
     &\quad {}- 2x^{5} - 2x^{6} - 23x^{7} + 14x^{8} + 31x^{9} \\
     &\quad {}+ 31x^{10} - 45x^{11} + 50x^{12} + 83x^{13} + 122x^{14} \\
     &\quad {}- 141x^{15} - 54x^{16} - 105x^{17} + 36x^{18} - 85x^{19} \\
     &\quad {}- 275x^{20} - 222x^{21} + 63x^{22} + 90x^{23} - 140x^{24} \\
     &\quad {}+ 253x^{25} + 399x^{26} + 234x^{27} + 190x^{28} - 87x^{29} \\
     &\quad {}+ 59x^{30} - 219x^{31} - 222x^{32} - 189x^{33} - 270x^{34} \\
     &\quad {}+ 152x^{35} + 56x^{36} + 123x^{37} + 158x^{38} - 41x^{39} \\
     &\quad {}+ 75x^{40} - 62x^{41} - 12x^{42} + 21x^{43} - 30x^{44} \\
     &\quad {}+ 7x^{45} + 4x^{46} - 3x^{47} + x^{48}.
    \end{aligned}
    $$

## Source or original work

    Colin Barker, conjectured generating function in Andrew Howroyd’s OEIS A286848 (2 August 2017), FORMULA, first entry. The sequence name and OFFSET specify the count and its index range.

## Definitions and assumptions

    For each integer $n\ge 1$, let $G_n=P_3\square P_n$, where $P_k$ is the path on $k$ vertices. The vertices are the labelled pairs in $\{1,2,3\}\times\{1,\ldots,n\}$, and two vertices are adjacent exactly when their Manhattan distance is one. A subset $S$ is dominating if every vertex belongs to $S$ or has a neighbor in $S$. It is inclusion-minimal if it is dominating and every proper subset of $S$ fails to dominate. Let $a(n)$ count these subsets, counting each labelled subset once.

## Source attribution

Authors: Colin Barker

Location: OEIS A286848, FORMULA, first entry beginning “G.f.”, attributed to Colin Barker and dated 2 August 2017. The sequence name specifies the counted sets and OFFSET 1,1 starts the series at n = 1.

Andrew Howroyd authored OEIS A286848. Colin Barker proposed the rational generating function on 2 August 2017. TrureTuring’s D5.S3.Combinatorics.Graph.Domination.BarkerMinimalGridSeries.whole_identity at commit 1161e97e2525bf5f234321685d4420c8c52f30a4 proves the identity for all positive widths.

Previous manuscript commit: `bb26ac4a3676d5d0a6952febb010960962d6f8c6`

## 中文题面

证明下列等式在形式幂级数环 $\mathbb{Q}[[x]]$ 中成立。

$$\sum_{n\ge 1} a(n)x^n=P(x)Q(x)^{-1}.$$

下列多项式满足 $Q(0)=1$，因此 $Q(x)$ 在 $\mathbb{Q}[[x]]$ 中可逆。

$$
\begin{aligned}
P(x) &= x\bigl(2 + 3x - 2x^{2} - x^{3} + 4x^{4} \\
 &\quad {}+ 10x^{5} - 14x^{6} - 32x^{7} - 29x^{8} - 2x^{9} \\
 &\quad {}- 21x^{10} - 140x^{11} - 140x^{12} + 126x^{13} + 80x^{14} \\
 &\quad {}+ 127x^{15} + 143x^{16} + 695x^{17} + 401x^{18} + 462x^{19} \\
 &\quad {}+ 582x^{20} - 8x^{21} - 490x^{22} - 660x^{23} - 721x^{24} \\
 &\quad {}- 960x^{25} - 714x^{26} - 925x^{27} + 25x^{28} + 206x^{29} \\
 &\quad {}+ 255x^{30} + 494x^{31} + 155x^{32} + 443x^{33} - 118x^{34} \\
 &\quad {}+ 80x^{35} - 71x^{36} - 172x^{37} + 78x^{38} - 105x^{39} \\
 &\quad {}+ 79x^{40} + 7x^{41} - 28x^{42} + 33x^{43} - 7x^{44} \\
 &\quad {}- 4x^{45} + 3x^{46} - x^{47}\bigr).
\end{aligned}
$$

$$
\begin{aligned}
Q(x) &= 1 - 2x - 2x^{2} - 4x^{3} + 8x^{4} \\
 &\quad {}- 2x^{5} - 2x^{6} - 23x^{7} + 14x^{8} + 31x^{9} \\
 &\quad {}+ 31x^{10} - 45x^{11} + 50x^{12} + 83x^{13} + 122x^{14} \\
 &\quad {}- 141x^{15} - 54x^{16} - 105x^{17} + 36x^{18} - 85x^{19} \\
 &\quad {}- 275x^{20} - 222x^{21} + 63x^{22} + 90x^{23} - 140x^{24} \\
 &\quad {}+ 253x^{25} + 399x^{26} + 234x^{27} + 190x^{28} - 87x^{29} \\
 &\quad {}+ 59x^{30} - 219x^{31} - 222x^{32} - 189x^{33} - 270x^{34} \\
 &\quad {}+ 152x^{35} + 56x^{36} + 123x^{37} + 158x^{38} - 41x^{39} \\
 &\quad {}+ 75x^{40} - 62x^{41} - 12x^{42} + 21x^{43} - 30x^{44} \\
 &\quad {}+ 7x^{45} + 4x^{46} - 3x^{47} + x^{48}.
\end{aligned}
$$
