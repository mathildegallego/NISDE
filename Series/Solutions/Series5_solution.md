Series 5 - October 7, 2026

## Exercise 1.

Consider a scalar standard Brownian motion (Wiener process) on (0,1].

 $i )$  Write a Matlab code to simulate a discretized Brownian motion  $B ( t )$  on  $t _ { j } = j A t$  (by simulating the independent increments) with  $\Delta t = 2 ^ { - 4 } , 2 ^ { - 6 } , 2 ^ { - 8 }$  , and compute the mean on all grid points over 20, 200, 2000 trajectories. Verify that E(B(t)) = 0. ii) Verify that the quadratic variation

converges a.s. to  $t$  as  $\Delta t \rightarrow 0$  , whereas the first variation

diverges as  $\Delta t \rightarrow 0$ .

## Solution

2) The results are shown in Figure 2.

## Exercise 2.

Consider the following SDE  $d X _ t = \mu X _ t d t + \sigma X _ t d W ( t ) , \quad t \in [ 0 , T ] \quad ( 2 . 1 )$   $X ( 0 ) = X _ 0 ,$ 

with  $X ( 0 ) \in \mathbb { R }$ ,  $\mu \in \mathbb { R }$ ,  $\sigma > 0$ .

1) Consider  $X ( 0 ) = 1 , \mu = 2 , \sigma = 1 ,$  and  $T = 1$ . Compute the Euler-Maruyama discretization  $\{ Y _ { n } \} _ { n = 0 } ^ { N }$  of (2.1) for  $\Delta t = \frac { T } { N } = 0 . 1 , 0 . 0 5 , 0 . 0 1 , 0 . 0 0 5 , 0 . 0 0 1$  and for a single realization plot  $\max _ { 0 \leq n \leq N } | X _ { t _ n } - Y _ n |$  versus (t) 2.  
2) Compute  $Z _ N = \max _ { 0 \leq n \leq N } \frac { | X _ { t n } - Y _ n | } { | \cdot | z | }$  for  $\Delta t = T / N$  with  $N = 1 0 0$  and  $M = 1 0 0 0$  independent trajectories and plot the empirical  $\text { C D F } ( \overline { Z } _ N )$ . Do the same computation for  $N = 1 0 0 0$ ; does  $\text { C D F } ( Z _ N )$  converge to a limit distribution ?  
3) What happens if you take  $Z _ N ^ \alpha = \max _ { 0 \leq n \leq N } \frac { | X _ { t , n } - Y _ n | } { ( \Delta t ) }$  for  $\alpha$  expectations ?

| 0.2 0.4 0.6 0.8                | 0 | 0.2 0.4 0.6 0.8                       |   | 0.2 0.4 0.6 0.8                  |
|--------------------------------|---|---------------------------------------|---|----------------------------------|
| Δt = 0.015625, 20 sample paths | 3 | \Delta t = 0.015625, 200 sample paths | 4 | Δt = 0.015625, 2000 sample paths |
|                                | 2 |                                       |   |                                  |

1)

| 1 |                                 |     |     |     | -2 -3 |                                  |     |     |     | -2 |                                   |     |     |     |     |
|---|---------------------------------|-----|-----|-----|-------|----------------------------------|-----|-----|-----|----|-----------------------------------|-----|-----|-----|-----|
| 0 | 0.2                             | 0.4 | 0.6 | 0.8 | 0     | 0.2                              | 0.4 | 0.6 | 0.8 | 1  | 0                                 | 0.2 | 0.4 | 0.6 | 0.8 |
|   | Δt = 0.0039062, 20 sample paths |     |     |     |       | Δt = 0.0039062, 200 sample paths |     |     |     |    | Δt = 0.0039062, 2000 sample paths |     |     |     |     |

0. 6 .6 0. 0.2 0.4 0.6 0.8

Figure 1: Discretized Brownian motion. The red and green lines are the empirical and exact averages, respectively.

1) The results are shown in Figure 3.  
2) The results are shown in Figure 4. Numerically, both histograms and CDFs stabilize as N increases, showing that  $Z _ { N }$  converges in distribution.  
3) The results are shown in Figures 5 and 6. The distribution shifts toward 0 as N increases, showing that  $Z _ { N } ^ { \alpha } \rightarrow 0$  for  $\alpha < 1 / 2$ .

## Exercise 3.

Consider the following one dimensional SDE -  $d X ( t ) = \lambda X ( t ) \, d t + \mu X ( t ) \, d W ( t ) , \quad 0 \leqslant t \leqslant T ,$  - - - - - (3.1)  $X(0)=X_{0},$  (3.2)

and set  $T = 1 , \, \lambda = 2 , \, \mu = 1$  and  $X _ { 0 } = 1$ . Consider  $\{ Y _ { n } \} _ { n = 0 } ^ { N }$  the Euler–Maruyama approximation with  $\Delta t = T / N$  and set

\$ce\_nmp=({E}|\_t-X(T) rp.

Consider various values of p and verify numerically that the Euler-Maruyama method satisfies

$$e _ { A t } ^ { s , p } \leqslant C _ p ( \Delta t ) ^ { 1 / 2 } \quad \text { f o r } p \geqslant 1 .$$

V B First varia ion \_} } B, t

Figure 2: Convergence of the quadratic variation  $V _ { 0 , t } ^ { 2 } ( B , \Delta t )$  to  $t$  (here at  $t = 1 )$  and divergence of the first variation  $V _ { 0 , t } ^ { 1 } ( B , \Delta t )$  as  $\Delta t \rightarrow 0$ .

$$\mathsf { m a x } | X ( t _ n ) - X _ n |
\propto ( \Delta t ) ^ { 1 / 2 }$$

Figure 3: Maximum error  $\max _ { 0 \leq n \leq N } | X ( t _ n ) - Y _ n |$  as a function of  $\sqrt { \Delta t }$ .

To evaluate  $\mathbb { E } [ | Y _ N - X ( T ) | ^ p ]$  you need to compute

$$\frac { 1 } { M } \sum _ { i = 1 } ^ M | Y _ { S _ i } ^ k - X ( T ) | ^ p ,$$

## i.e., the average over M\$ realizations of the random variables at time T = 1. For that:

1) take  $M = 1 0 ^ { 5 }$  independent discretized Brownian paths over  $[ 0 , 1 ]$  with  $\delta t = 2 ^ { - 1 0 } ,$   
2) for each path apply EM with  $\Delta t = 2 ^ l \delta t , 1 \leqslant l \leqslant 5$  and store the endpoint error (at  $t = T )$ ,  
3) take the mean over the error and then report the result ( $\Delta t$  versus  $e _ { \Delta t } ^ { S _ { 1 } p }$  in a loglog plot. Can you give an estimation of the constant  $C _ p$ ?

Consider now the following SDE

$$d X ( t ) = - \lambda X ( t ) d t + \mu d W ( t ) , \quad 0 \leqslant t \leqslant T , \quad ( 3 . 2 )
X ( 0 ) = X _ 0 .$$

Verify that, due to the constant diffusion coefficient, the Euler-Maruyama method applied to (3.3) satisfies  $e _ { A t } ^ { s , p } \leqslant C _ p \Delta t \quad \text { f o r } p \geqslant 1 .$ 

## X

Figure 4: Left: histogram of  $Z _ { N }$  for  $N = 1 0 0 .$  Middle: histogram of  $Z _ { N }$  for  $N = 1 0 0 0 .$  Right: empirical CDFs of  $Z _ N$  for  $N = 1 0 0$  and  $N = 1 0 0 0$ .

m ax{0}nn |X(tn)- X {n|  $- \propto x ^ { 1 / ( 2 \alpha ) }$   $( \Delta t ) ^ \alpha$  045 05 0.55 06

Figure 5: Error  $\operatorname* { m a x } _ { 0 \leq n \leq N } | X ( t _ { n } ) - Y _ { n } |$  as a function of  $( \Delta t ) ^ { \alpha } , \, \alpha = 0 . 2$ .

The results related to model 1, i.e. (3.1), and model 2, i.e. (3.2), are shown in Figure 7. The numerical experiments confirm that the Euler-Maruyama method has strong order of convergence 1/2 for model 1 and strong order 1 for model 2. The corresponding constants  $C _ p$  can be estimated from the computed errors through

and

C. for model 2.

The estimated values of these constants for p = 1, 2, 3, 4 are reported in Table 1.

| p | C_n for model 1 | Cn for model 2 |
|---|-----------------|----------------|
| 1 | 4.306042        | 0.420147       |
| 2 | 10.006120       | 0.522466       |
| 3 | 20.494934       | 0.606424       |
| 4 | 34.742672       | 0.678945       |

Table 1: Estimated constants  $C _ { p }$  in the bounds  $e _ { A t } ^ { s p } \leqslant C _ { p } ( \Delta t ) ^ { 1 / 2 }$  for model 1 and  $e _ { \Delta t } ^ { s , p } \leqslant C _ { p } \Delta t$  for model 2.

Exercise 4.

100 000

5.

Figure 6: Left: histogram of  $Z _ { N } ^ { \alpha }$  for  $N = 1 0 0 .$  Middle: histogram for  $N = 1 0 0 0$ . Right: empirical CDFs for  $N = 1 0 0$  and  $N = 1 0 0 0 .$ 

10 a 10-3 At 102

Figure 7: Log-log plots of the strong error  $e _ { \Delta t } ^ { S , p }$  for  $p = 1 , 2 , 3 , 4 .$  The numerical results show strong order of convergence 1/2 for model 1 and order 1 for model 2.

Let us consider the stochastic basis  $( \Omega , \mathcal { A } , \mathbb { P } ; ( \mathcal { F } _ { t } ) _ { t \geq 0 } )$  and the following  $1 D$  autonomous SDE

a = e +0(X), te N. - (4.1)

The stochastic \theta-method applied to (4.1) reads

$$Y _ { n + 1 } = Y _ n + \theta \Delta t b ( Y _ { n + 1 } ) + ( 1 - \theta ) \Delta t b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n$$

Assume  $b , \sigma$  to satisfy a global Lipschitz condition and a linear growth bound.

1) Show that if  $\Delta t < \frac { 1 } { r ^ { n } }$  the numerical solution is well defined (uniquely exists)

Hint. You can show that the map  $\varphi ( x ) = \theta b ( x ) \Delta t + \gamma , \, \gamma = Y _ n + ( 1 - \theta ) b ( Y _ n ) \Delta t + \sigma ( Y _ n ) \Delta W _ n$  is contractive

2) Show that  $\exists C > 0$  independent of  $N$  and  $\Delta t :$  sup  $\mathbb { E } [ | Y _ n | ^ 2 ] \leqslant C$   $0<n<$ 

Hint. multiply (4.2) by  $Y _ n$  and use the identity  $( Y _ { n + 1 } - Y _ n ) Y _ n = \frac { 1 } { 2 } Y _ n ^ 2 - \frac { 1 } { 2 } ( Y _ { n + 1 } - Y _ n ) ^ 2$  3) Assume further that  $b \in C ^ 2 ( \mathbb { R } )$  with bounded first and second derivatives. Prove that, for  $\theta \in [ 0 , 1 ]$  , the stochastic \theta-method achieves strong order 1/2.

1) Considering  $\varphi ( x ) = \theta b ( x ) \Delta t + \gamma , \, \gamma = Y _ { n } + ( 1 - \theta ) b ( Y _ { n } ) \Delta t + \sigma ( Y _ { n } ) \Delta W _ { n } ,$  we have

 $| \varphi ( x ) - \varphi ( y ) | \leq \theta \Delta t | b ( x ) - b ( y ) |$   $\leq K \theta \Delta t | x - y |$   $<\left|x-y\right|$  - (4.3) -

where in the last line we use the condition  $\Delta t < \frac { 1 } { r _ 0 }$  . Therefore, under this condition,  $\varphi : \mathbb { R } \to \mathbb { R }$  is a contractive map and, via the Banach theorem, there exists a unique fixed point  $y$  of  $\varphi ,$  i.e.  $y = \varphi ( y )$ . Setting  $Y _ { n + 1 } = y$  we are done.

## 2) Assume that $\Delta t$

$$\frac { 1 } { 2 } Y _ { n + 1 } ^ 2 - \frac { 1 } { 2 } Y _ n ^ 2 - \frac { 1 } { 2 } ( Y _ { n + 1 } - Y _ n ) ^ 2 = ( Y _ { n + 1 } - Y _ n ) Y _ n$$

 $= \theta \Delta t b ( Y _ { n + 1 } ) Y _ n + ( 1 - \theta ) \Delta t b ( Y _ n ) Y _ n + \sigma ( Y _ n ) \Delta W _ n Y _ n$  -  $\leq \theta \Delta t K | Y _ { n + 1 } - Y _ n | | Y _ n | + \Delta t b ( Y _ n ) Y _ n + \sigma ( Y _ n ) \Delta W _ n Y _ n$   $\Rightarrow Y _ { n + 1 } ^ 2 \leqslant Y _ n ^ 2 + ( Y _ { n + 1 } - Y _ n ) ^ 2 + \Delta t \theta K | Y _ { n + 1 } - Y _ n | ^ 2 + \Delta t \theta K | Y _ n | ^ 2$  (4.4)

+24th(Y\_ni) {n+2 (Y\_n)W{n Y\_n

Moreover,

 $| Y _ { n + 1 } - Y _ n | \leqslant \theta \Delta t | b ( Y _ { n + 1 } ) - b ( Y _ n ) | + \Delta t | b ( Y _ n ) | + | \sigma ( Y _ n ) \Delta W _ n |$  and, therefore, using the Lipschitz continuity

 $| Y _ { n + 1 } - Y _ n | \leq \frac { 1 } { 1 - \theta _ { 2 , 2 } l _ K } ( \Delta t | b ( Y _ n ) | + | \sigma ( Y _ n ) \Delta W _ n | )$   $\Rightarrow | Y _ { n + 1 } - Y _ { n | } ^ 2 \leq \frac { 2 } { ( 1 - \theta _ { 1 1 } ) ^ 2 } ( \Delta t ) ^ 2 | b ( Y _ n ) | ^ 2 + \frac { 2 } { ( 1 - \theta \Delta t K ) ^ 2 } | \sigma ( Y _ n ) \Delta W _ n | ^ 2$  Here and in the following, K > 0 denotes a generic constant, large enough to absorb all Lipschitz and linear-growth constants, whose value may change from line to line. Taking expectation we get  $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] \leq \mathbb { E } [ Y _ n ^ 2 ] + \mathbb { E } [ U _ n ) ^ 2 ] \frac { 2 ( 1 + \theta \Delta t K ) } { ( 1 - \theta \Delta t K ) ^ 2 } ( \Delta t ) ^ 2 + \frac { 2 ( 1 + \theta A t K ) } { ( 1 - \theta \Delta t K ) ^ 2 } \mathbb { E } [ ( \sigma ( Y _ n ) \Delta W _ n ) ^ 2 ]$   $+ \theta \Delta t K \mathbb { E } [ Y _ n ^ 2 ] + 2 \Delta t \mathbb { E } [ Y _ n b ( Y _ n ) ]$   $\leq \mathbb { E } [ Y _ n ^ 2 ] + \mathbb { E } [ Y _ n ^ 2 ] \frac { 2 ( 1 + \theta A H ) ( ( A t ) ^ 2 + \Delta t ) } { ( 1 - \theta - \phi \Delta t ) ^ 2 } K + \frac { 2 ( 1 + \theta A H ) ^ 2 + \Delta t } { ( 1 - \theta - \theta \Delta t ) ^ 2 } K$   $+ \theta \Delta t K \mathbb { E } [ Y _ n ^ 2 ] + \Delta t \mathbb { E } [ Y _ n ^ 2 ] + \Delta t K ( 1 + \mathbb { E } [ Y _ n ^ 2 ] )$   $= \mathbb { E } [ Y _ n ^ 2 ] \left ( 1 + \frac { 2 ( 1 + \theta A t ) ( ( A t ) ^ 2 + \Delta t ) } { ( 1 - \theta A ( K ) ^ 2 } K + \theta \Delta t K + \Delta t + \Delta t K \right )$   $+ \frac { 2 ( 1 + \theta \Delta t ) ( A t ) ^ 2 + \Delta t ) } { ( 1 - \theta ) ( 1 / 2 + \Delta t ) } K + \Delta t K .$ 

## where in the second inequality we used the linear-growth bound

$$| b ( x ) | ^ 2 + | \sigma ( x ) | ^ 2 \leqslant K ( 1 + | x | ^ 2 ) ,$$

the identity

and Young’s inequality  $\mathbb { E } [ ( \sigma ( Y _ n ) \Delta W _ n ) ^ 2 ] = \Delta t \mathbb { E } [ \sigma ( Y _ n ) ^ 2 ] ,$   $2 | Y _ n b ( Y _ n ) | \leqslant | Y _ n | ^ 2 + | b ( Y _ n ) | ^ 2 .$ 

Having  $\Delta t < \frac { 1 } { r _ { 0 } }$  guarantees to find explicit positive constant  $C , D > 0$  such that

$$\mathbb { E } [ Y _ { n + 1 } ^ 2 ] \leqslant \mathbb { E } [ Y _ n ^ 2 ] ( 1 + C \Delta t ) + D \Delta t .$$

Now, we prove by induction that for all n it holds:

 $\mathbb { E } [ Y _ n ^ 2 ] \leqslant ( \mathbb { E } [ Y _ 0 ^ 2 ] + D n \Delta t ) \exp \{ C n \Delta t \} .$  Obviously, (4.9) holds for n = 0. Now, suppose that (4.9) is valid for n, then from (4.8) -  $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] \leq \mathbb { E } [ Y _ n ^ 2 ] ( 1 + C \Delta t ) + D \Delta t$   $\leqslant ( \mathbb { E } [ Y _ 0 ^ 2 ] + D n \Delta t ) \exp \{ C n \Delta t \} ( 1 + C \Delta t ) + D \Delta t$   $\leqslant ( \mathbb { E } [ Y _ { 0 } ^ { 2 } ] + D n \Delta t ) \exp \{ C n \Delta t \} \exp \{ C \Delta t \} + D \Delta t \exp \{ C n \Delta t \} \exp \{ C \Delta t \}$   $= ( \mathbb { E } [ Y _ 0 ^ 2 ] + D ( n + 1 ) \Delta t ) \exp \{ C ( n + 1 ) \Delta t \} .$  Then, for all n one has

B[12] < (BD] + DT) ep(CT).

\_ (4.11)

Alternately to induction, one could also use a discrete Gronwall lemma.

3) Let us consider the process  $\bar { X } _ t$  such that

 $\int \frac { d \bar { X } _ t } { \bar { x } } = b ( \bar { X } _ t ) d t + \sigma ( \bar { X } _ t ) d W _ t , \quad \text { f o r } t _ n < t < t _ { n + 1 } \quad ( 4 . 1 2 )$  )

and denote  $( L f ) ( x ) = b ( x ) f ' ( x ) + \frac { 1 } { 2 } \sigma ^ 2 ( x ) f ' ' ( x )$  the associated generator. We rewrite the integral form of (4.12) as follows

$$= Y _ n + ( 1 - \theta ) \Delta t b ( Y _ n ) + \theta \Delta t b ( \bar { X } _ { t _ { n + 1 } } ) + \sigma ( Y _ n ) \Delta W _ n + \mathcal { E } ,$$

where

$$\mathcal { E } = ( 1 - \theta ) \int _ { t _ 0 } ^ { t _ { m + 1 } - 1 } ( b ( X _ s ) - b ( Y _ n ) ) d s + \theta \int _ { s _ 0 } ^ { t _ { m + 1 } } ( b ( X _ n ) - b ( X _ { t _ n + 1 } ) ) d s
+ \int _ 0 ^ { t _ n + 1 } ( \sigma ( \bar { X } _ n ) - \sigma ( Y _ n ) ) d W _ s
= ( 1 - \theta ) \int _ { t _ 1 } ^ { t _ { m - 1 } } \left [ \int _ { t _ 2 } ^ { t _ 2 } ( L b ) ( \bar { X } _ r ) d r + \int _ { t _ 2 } ^ { t _ 2 } ( t ^ t \sigma ) ( \bar { X } _ r ) d W _ r \right ] d s$$

+ (e(R)-e%,)aw,

+ 7 oX) - 0)0, = 6, +65 + 6%

in which we defined

$$\mathcal { E } _ 1 = \int _ 0 ^ { t _ { m - 1 } } \int _ 0 ^ { t _ m - 1 } ( L b ) ( \vec { X } _ r ) H _ { \theta ( s - r ) d r d s } ,$$

$$\mathcal { E } _ 3 = \int _ 0 ^ { t _ { n + 1 } } ( \sigma ( \bar { X } _ { n } ) - \sigma ( Y _ { n } ) ) d W _ { n } .$$

Notice that  $| H _ { \theta } | \leqslant 1$  for all  $\theta \in [ 0 , 1 ]$ . We thus have  $\bar { X } _ { t _ { n + 1 } } - Y _ { n + 1 } = \theta \Delta t ( b ( \bar { X } _ { t _ { n + 1 } } ) - b ( Y _ { n + 1 } ) ) + \mathcal { E } _ 1 + \mathcal { E } _ 2 + \mathcal { E } _ 3 .$  In the following, we use  $\mathbb { E }$  to denote  $\mathbb { E } [ \cdot | \mathcal { F } _ { n } ]$  and  $\int$  for  $\int _ { t } ^ { t _ { n + 1 } } ^ { t _ { n + 1 } } .$  Let us start by showing that  $q _ { 2 } = 1 .$  We have in a r e a al (41

Hence, by assuming that  $\Delta t < \frac { 1 } { 2 \theta K }$  when  $\theta \in ( 0 , 1 ]$ ,  $\mathbb { E } [ | \bar { X } _ { t _ { n + 1 } } - Y _ { n + 1 } | ^ 2 ] \leq \frac { 4 } { 1 - 4 ( \theta A L K ) ^ 2 } \mathbb { E } [ | \mathcal { E } _ 1 | ^ 2 + | \mathcal { E } _ 2 | ^ 2 + | \mathcal { E } _ 3 | ^ 2 ] .$  Observe that similarly  $\mathbb { E } [ | ( L _ s b ) ( \bar { X } _ s ) | ^ 2 ] \leqslant C ( 1 + \mathbb { E } [ | \bar { X } _ s | ^ 2 ] ) \leqslant C ( 1 + | Y _ n | ^ 2 ) ,$   $\mathbb { E } [ | ( b ' \sigma ) ( \bar { X } _ s ) | ^ 2 ] \leqslant C ( 1 + \mathbb { E } [ | \bar { X } _ s | ^ 2 ] ) \leqslant C ( 1 + | Y _ n | ^ 2 ) ,$ 

where  $C > 0$  denotes a generic constant depending only on the Lipschitz and growth constants of  $b , \, \sigma$  and on T.

Therefore we can bound  $\mathcal { E } _ 1 , \mathcal { E } _ 2$  , and  $\mathcal { E } _ 3$  as follows

$$\leq \Delta t \int \mathbb { E } [ | ( b ' \sigma ) ( \bar { X } _ r ) | ^ 2 ] d r \, d s \leq C \Delta t ^ 3 ( 1 + | Y _ n | ^ 2 )
\mathbb { E } [ \mathcal { E } _ 3 [ ^ 2 ] = \mathbb { E } \left [ \left [ \int ( \sigma ( \bar { X } _ s ) - \sigma ( Y _ n ) \right ) \, d W _ r \left ( \left . \right ] ^ 2 \right ]$$

$$\leq \int \mathbb { E } [ | \sigma ( \bar { X } _ s ) - \sigma ( Y _ n ) | ^ 2 ] \, d s
\leq \int ( 2 K ^ 2 \mathbb { E } [ \bar { X } _ s - Y _ n ] ^ 2 ] ) d s
\leq 2 K ^ 2 C ( 1 + | Y _ n | ^ 2 ) \int ( s - t _ n ) d s$$

C(1+Y\_}|^2)^2.

Hence  $\mathbb { E } [ [ \bar { X } _ { t _ { n + 1 } } - Y _ { n + 1 } ] ^ { 2 } ] ^ { 1 / 2 } \leq C ( 1 + | Y _ n | ^ { 2 } ) ^ { 1 / 2 } \Delta t ,$ 

implying  $q _ 2 = 1$ .

Let us now study  $q _ 1$  :

$$| \mathbb { E } [ \bar { X } _ { t _ { n + 1 } } - Y _ { n + 1 } ] | \leq | \mathbb { E } [ \theta \Delta t ( \bar { X } _ { t _ { n + 1 } } ) - b ( Y _ { n + 1 } ) ) ] | + \left | \mathbb { E } [ \int ( L b ) ( \bar { X } _ r ) H _ 0 ( s - r ) d r d s \right ]$$

$$\leq \theta K \Delta t \mathbb { E } [ | \bar { X } _ { t _ { n + 1 } } - Y _ { n + 1 } | ^ { 2 } ] ^ { 1 / 2 } + C ( 1 + | Y _ n | ^ { 2 } ) ^ { 1 / 2 } \Delta t ^ 2$$

Hence  $q _ 1 = 2$ .

In conclusion: