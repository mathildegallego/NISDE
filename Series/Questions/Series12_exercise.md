## Series 12 - December 2, 2026

## Exercise 1.

Given a stochastic basis  $( \Omega , \mathcal { F } , \mathbb { P } , \{ \mathcal { F } _ t \} _ t )$  , consider the McKean–Vlasov SDE

 $d X _ t = b ( X _ t , \mu _ t ) d t + \sigma ( X _ t , \mu _ t ) d W _ t , \quad \mu _ t = \mathcal { L } ( X _ t ) , \quad X _ 0 = \xi , \quad ( 1 . 1 )$  where  $W$  is an m-dimensional Brownian motion,  $\xi \in L ^ 2 ( \Omega ; \mathbb { R } ^ d )$  is  $\mathcal { F } _ { 0 }$  -measurable and independent of W, and  $b : \mathbb { R } ^ d \times \mathcal { P } _ 2 ( \mathbb { R } ^ d ) \to \mathbb { R } ^ d , \sigma : \mathbb { R } ^ d \times \mathcal { P } _ 2 ( \mathbb { R } ^ d ) \to \mathbb { R } ^ { d \times m }$  satisfy, for some  $L > 0$ ,  $| b ( x , \mu ) - b ( y , \nu ) | + \| \sigma ( x , \mu ) - \sigma ( y , \nu ) \| _ { \mathbb { F } } \leq L ( | x - y | + \mathcal { W } _ 2 ( \mu , \nu ) ) .$ 

The aim of this exercise is to prove the existence and pathwise uniqueness of a strong solution X\_t} of (1.1) on  $[ 0 , T ]$  such that  $\mathbb { E } [$  sup  $| X _ { t } | ^ { 2 } ] < \infty$ .

\$0 < t <T

1) Show that the coefficients satisfy the linear-growth bound

 $| b ( x , \mu ) | ^ 2 + \| \sigma ( x , \mu ) \| _ { \xi } ^ 2 \leq C \left ( 1 + | x | ^ 2 + \int _ { \mathbb { H } ^ 2 } | z | ^ 2 \mu ( d z ) \right ) .$  2) For  $\tau \in ( 0 , 1 ]$ , let  $\mathcal { M } _ \tau = \{ \nu \in C ( [ 0 , \tau ] ; \mathcal { P } _ 2 ( \mathbb { R } ^ d ) ) : \nu _ 0 = \mathcal { L } ( \xi ) \} ,$   $d _ \tau ( \nu , \eta ) = \operatorname { s u p } \mathcal { W } _ 2 ( \nu _ t , \eta _ t ) .$  95tr

Show that  $( \mathcal { M } _ \tau , d _ \tau )$  is complete (you may use completeness of  $( \mathcal { P } _ 2 ( \mathbb { R } ^ d ) , \mathcal { W } _ 2 ) )$ . For any deterministic flow  $\nu \in \mathcal { M } _ \tau$  , consider the classical SDE

$$d X _ t ^ \nu = b ( X _ t ^ \nu , \nu _ t ) d t + \sigma ( X _ t ^ \nu , \nu _ t ) d W _ t , \quad X _ 0 ^ \nu = \xi .$$

Show that (1.4) admits a unique strong solution with Elsup, |X{ } { < and that the map

$$\Phi : \mathcal { M } _ \tau \rightarrow \mathcal { M } _ \tau , \qquad ( \Phi ( \nu ) ) _ t = \mathcal { L } ( X _ t ^ \nu ) ,$$

is well-defined.

3) For  $\nu , \eta \in \mathcal { M } _ \tau$  , couple the two solutions  $X ^ \nu$  and  $X ^ \eta$  using the same  $\xi$  and  $W$ . Show that

for  $0 \leqslant t \leqslant \tau$  , with  $C$  independent of  $\tau \leqslant 1 , \nu$  and  $\eta$ . Deduce that  $\Phi$  is a contraction for sufficiently small  $\tau$ .  
4) Use Banach’s fixed point theorem to prove existence and pathwise uniqueness for (1.1) on [0, \tau]. Explain how to extend the solution to any finite interval [0, T]. Finally, prove that

## Exercise 2.

Consider the interacting particle system

$$d X _ t ^ { i , M } = b ( X _ t ^ { i , M } , \mu _ t ^ M ) d t + \sigma ( X _ t ^ { i , M } , \mu _ t ^ M ) d W _ t ^ i ,$$

)

where  $( \xi ^ { i } , W ^ { i } ) _ { i = 1 } ^ { M }$  are i.i.d. pairs,  $\xi ^ { i } \in L ^ { 2 } ( \Omega ; \mathbb { R } ^ { d } )$  is independent of the  $m$ -dimensional Brownian motion  $W ^ { i } ,$  and the coefficients  $b$  and  $\sigma$  satisfy

$$| b ( x , \mu ) - b ( y , \nu ) | + \| \sigma ( x , \mu ) - \sigma ( y , \nu ) \| _ { \mathbb { F } } \leq L ( | x - y | + \mathcal { W } _ 2 ( \mu , \nu ) ) .$$

Here  $b$  and  $\sigma$  take values in  $\mathbb { R } ^ { d }$  and  $\mathbb { R } ^ { d \times m } ,$  respectively, and  $\| \cdot \| _ { \mathrm { F } }$  denotes the Frobenius norm. The aim of this exercise is to prove that (2.1) is well-posed and that its moments can be bounded independently of the number of particles.

1) For  $\mathbf { x } = ( x _ 1 , . . . , x _ M )$  and  $\mathbf { y } = ( y _ 1 , . . . , y _ M )$  in  $\mathbb { R } ^ { M d } ,$  set

$$\mu _ N ^ M = \frac { 1 } { M } \sum _ { i = 1 } ^ M \delta _ { i n } , \qquad \text { N i } _ { M } ^ 2 = \frac { 1 } { M } \sum _ { i = 1 } ^ M | x _ i | ^ 2 .$$

Show that  $\mathcal { W } _ 2 ^ 2 ( \mu _ X ^ M , \mu _ y ^ M ) \leqslant | \mathbf { x } - \mathbf { y } | _ M ^ 2 .$  2) Rewrite (2.1) as a classical SDE in  $\mathbb { R } ^ { M d }$ , . 12.0  $d \mathbf { X } _ t ^ M = B ^ M ( \mathbf { X } _ t ^ M ) d t + S ^ { M } ( \mathbf { X } _ t ^ M ) d \mathbf { W } _ t .$  Give the expressions for B^ 3d and S^34 . Show that  $| B ^ { M } ( \mathbf { x } ) - B ^ { M } ( \mathbf { y } ) | _ M ^ 2 + \| S ^ { M } ( \mathbf { x } ) - S ^ { M } ( \mathbf { y } ) \| _ { F , M } ^ { 2 } \leqslant C | \mathbf { x } - \mathbf { y } | _ M ^ 2 ,$  where  $\| A \| _ { F , M } ^ { 2 } = M ^ { - 1 } \| A \| _ { F } ^ { 2 }$  for an  $M d \times M m$  matrix A, and  $C$  is independent of  $M$ . Deduce that (2.1) admits a unique strong solution on [0, T] for any T > 0. 3) Show that  $( X ^ { 1 , M } , . . . , X ^ { M , M } )$  is exchangeable. Does this imply that the particles are independent? 4) Using the linear-growth bound implied by (2.2), prove that

with  $C _ T$  independent of  $M$ . 1M 0<t )

## Exercise 3.

and the associated interacting particle system

Consider the following McKean-Vlasov SDE  $d X _ t = ( \mathbb { E } [ X _ t ] - X _ t ) d t + \sigma _ 0 d W _ t , \quad X _ 0 = \xi , \quad ( 3 . 1 )$   $d X _ t ^ { t , M } = ( m _ t ^ { M } - X _ t ^ { t , M } ) d t + \sigma _ 0 d W _ t ^ i , \qquad X _ 0 ^ { i , M } = \xi ^ i ,$  - 1 00

where  $\sigma _ { 0 } > 0$  and  $( \xi ^ { i } , W ^ { i } ) _ { i = 1 } ^ { M }$  are i.i.d. pairs, with  $\xi ^ { i }$  distributed as  $\xi \in L ^ { 2 }$  and independent of  $W ^ { i } .$ 

## 1) Are (3.1) and (3.2) well-posed? Justify your answer.

2) Let  $X ^ i$  denote the solution of (3.1) driven by  $W ^ i$  and with initial condition  $\xi ^ i$ . Give an explicit expression for  $X _ t ^ i$ . Derive the SDE satisfied by the empirical mean  $m _ t ^ M$  and by the deviations  $X _ t ^ { i , M } - m _ t ^ M$ . Deduce an explicit expression for  $X _ t ^ { i , M }$ . In the case  $\xi = 0$ , compute  $\mathbb { E } | X _ T ^ i , M - X _ T ^ i | ^ 2$ .  
3) Derive the Euler-Maruyama approximation  $Y _ n ^ { i , M }$  of (3.2). Show numerically in MATLAB its strong convergence as  $\Delta t \rightarrow 0$  for a fixed number of particles  $M = 3 2$ . Take  $T = 1 , \xi = 0 , \, \sigma _ 0 = 1$  and  $\Delta t = 2 ^ { - k } ,$   $k = 2 , . . . , 7 .$  Estimate the terminal strong error by

where R = 512 is the number of independent realizations of the entire particle system. Use the same Brownian paths for the exact and numerical solutions (and for different time steps). Plot the error as a function of  $\Delta t$  in logarithmic scale and estimate the order of convergence. Why is the observed order possibly better than 1/2?

Hint: For a time interval  $[ t , t + h ]$  , jointly simulate the Brownian increment  $\Delta W = W _ { t + h } - W _ { t }$  and the Gaussian random variable  $J _ h = \int _ t ^ { t + h } e ^ { - ( t + h - s ) } d W _ s$ . Their covariance is  $1 - e ^ { - h }$ , whereas  $\text { V a r } ( J _ h ) = ( 1 - e ^ { - 2 h } ) / 2$ . Use the finest grid to generate coupled increments.

4) Fix  $T = 1 , \xi = 0$  and  $\sigma _ 0 = 1$ . Using the exact solutions of point 2, show numerically that the strong particle error converges as  $M \rightarrow \infty$ . Take  $M = 2 ^ k$  ,  $k = 3 , . . . , 1 0$ , and  $R = 5 1 2$  independent realizations for each M. Compare with the theoretical rate. Finally, for M = 32, plot also

as a function of At. Does it tend to zero as At → 0?

"

## Exercise 4.

Consider the noisy Kuramoto model

$$d \theta _ t ^ { i , M } = \frac { \kappa } { M } \sum _ { i = 1 } ^ M \sin ( \theta _ i ^ { j , M } - \theta _ i ^ { i , M } ) d t + \sigma _ 0 d W _ i ^ i , \quad \theta _ 0 ^ { i , M } = \xi ^ i , \quad i = 1 , \dots , M ,$$

where  $\kappa > 0 , \, \sigma _ { 0 } > 0 ,$  the  $W ^ { i }$  are independent Brownian motions and the  $\xi ^ { i }$  are i.i.d. and independent of the Brownian motions. We work with real-valued lifts of the phases; the phases on the circle are obtained by reduction modulo 2\pi.

1) Write the associated McKean-Vlasov SDE and verify that the hypotheses of the well-posedness theorems are satisfied (assuming  $\xi ^ i \in L ^ 2$ ). Give the Euler–Maruyama method for (4.1). Show that the drift can be evaluated with O(M) operations per time step by introducing the empirical quantities

$$C ( \theta ) = \frac { 1 } { M } \sum _ { j = 1 } ^ M \cos ( \theta ^ j ) , \quad S ( \theta ) = \frac { 1 } { M } \sum _ { j = 1 } ^ M \sin ( \theta ) .$$

2) We recall the idea of the random batch Euler method. For a generic interacting particle system with pairwise drift

the direct evaluation of all pairwise interactions in one Euler–Maruyama step costs  $O ( M ^ { 2 } )$  operations. Instead of computing the interaction of each particle with all the other particles, the random batch method approximates the interaction using only a randomly selected small group of particles.

Assume that  $p \geqslant 2$  divides  $M .$  At the beginning of each time step, randomly and uniformly partition the M particles into M/p disjoint batches of size p, independently of the past and of the Brownian increments. Denote by  $\mathcal { C } _ n ( i )$  the batch containing particle  $i$ . Keeping the self-interaction exactly, the random batch approximation of the full drift at a fixed configuration x is

The prefactor compensates for the fact that each particle interacts with only p - 1 of the other M - 1 particles. One performs an Euler-Maruyama step with this approximate drift and the usual Brownian increments, updating all particles simultaneously, and draws a new independent partition at the next time step. The direct evaluation of the batch interactions costs O(Mp) operations per step, which is O(M ) for fixed p (in addition to the partition, which can be generated in O(M ) operations).

For the Kuramoto model,  $K ( x , y ) = \kappa \sin ( y - x )$  and  $K ( x , x ) = 0$ . Thus the random batch Euler method is defined by

$$Z _ { n + 1 } ^ { i , M } = Z _ n ^ { i , M } + \Delta t F _ i ^ { \text { R B } } ( \mathbf { Z } _ n , \mathcal { C } _ n ) + \sigma _ 0 \Delta W _ n ^ i ,$$

where

Explain how the batches can be generated using a uniformly random permutation in MATLAB. Show that, for any fixed configuration  $\theta$ , the random batch force is an unbiased estimator of the full force in (4.1). What happens when p = M?

Reference: S. Jin, L. Li and J.-G. Liu, Random Batch Methods (RBM) for interacting particle systems, Journal of Computational Physics, 400 (2020), 108877.

3) Study numerically in MATLAB the strong convergence of Euler-Maruyama and random batch Euler.

Take  $T = 1 , \, M = 3 2 , \, p = 4 , \, \kappa = 2 , \, \sigma _ 0 = 0 . 5$  and  $\xi ^ i \sim \mathcal { U } ( - \pi , \pi )$ . Use  $\Delta t = 2 ^ { - k } , \, k = 3 , . . . , 7 ,$  and R = 128 independent realizations of the particle system. Since the exact solution is not known, use Euler–Maruyama with  $\Delta t _ { \mathrm { r e f } } = 2 ^ { - 1 1 }$  as a reference solution  $Y _ { \mathrm { r e f } } ^ { r , n }$  at time T.

Couple all approximations and the reference solution using the same initial conditions and Brownian paths. Plot the following root mean-square terminal errors against  $\Delta t$  in logarithmic scale:

$$E _ { \text { E M d } } ( \Delta t ) = \left ( \frac { 1 } { R M } \sum _ { i = 1 } ^ M \sum _ { i = 1 } ^ M N _ { T , M } ^ { ( M _ i ) } - Y _ { i n k } ^ i t _ i ( r ) } | ^ 2 \right ) ^ { 1 / 2 } \Big ) ^ { 1 / 2 }
E _ { \text { R B } } ( \Delta t ) = \left ( \frac { 1 } { R M } \sum _ { r = 1 } ^ M \sum _ { r = 1 } ^ { M } \left | Z _ { T , l , l } ^ { t , k ( r ) } - Y _ { r e t } ^ { t , k ( r ) } \right | ^ 2 \right ) ^ { 1 / 2 }$$

Estimate the corresponding orders of convergence. Explain why the random batch method does not necessarily provide a computational advantage for the Kuramoto model.

4) Justify the order of the additional error due to the random batches. Using the synchronous coupling of the full Euler scheme  $\mathbf { Y } _ { n }$  and the random batch scheme  $\mathbf { Z } _ { n } ,$  prove that

where C\_{F is independent of the time step and of M. Hint: Condition on the past before taking the expectation of the squared error. Use the unbiasedness in point 2 and boundedness of the force.