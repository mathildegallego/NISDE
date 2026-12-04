## Series 5 - October 7, 2026

## Exercise 1.

Consider a scalar standard Brownian motion (Wiener process) on (0,1].

 $i )$  Write a Matlab code to simulate a discretized Brownian motion  $B ( t )$  on  $t _ { j } = j A t$  (by simulating the independent increments) with  $\Delta t = 2 ^ { - 4 } , 2 ^ { - 6 } , 2 ^ { - 8 } ,$  and compute the mean on all grid points over 20, 200, 2000 trajectories. Verify that E(B(t)) = 0. ii) Verify that the quadratic variation

$$V _ { d x } ^ 2 ( B , \Delta t ) = \sum _ { k = 0 } ^ { n - 1 } | B _ { t _ k , 1 } - B _ { t _ k } | ^ 2$$

converges a.s. to  $t$  as  $\Delta t \rightarrow 0$  , whereas the first variation

diverges as  $\Delta t \rightarrow 0$ .

## Exercise 2.

Consider the following SDE d = xide + o X(), te (0.71013  $X ( 0 ) = X _ 0 ,$ 

with  $X ( 0 ) \in \mathbb { R } , \mu \in \mathbb { R } , \sigma > 0$ .

1) Consider  $X ( 0 ) = 1 , \mu = 2 , \sigma = 1$ , and  $T = 1$ . Compute the Euler-Maruyama discretization  $\{ Y _ { n } \} _ { n = 0 } ^ { N }$  of (2.1) for  $\Delta t = \frac { T } { N } = 0 . 1 , 0 . 0 5 , 0 . 0 1 , 0 . 0 0 5 , 0 . 0 0 1$  and for a single realization plot  $\max _ { 0 \leq n \leq N } | X _ { t _ n } - Y _ n |$  versus (41) 3 .  
2) Compute  $Z _ N = \max _ { 0 \leq n \leq N } \frac { X _ { t _ { t n } - Y _ { n 1 } } } { ( \lambda _ { t n } ) ^ 2 }$  for  $\Delta t = T / N$  with  $N = 1 0 0$  and  $M = 1 0 0 0$  independent trajectories and plot the empirical  $\text { C D F } ( Z _ N )$ . Do the same computation for  $N = 1 0 0 0$ ; does  $\text { C D F } ( Z _ N )$  converge to a limit distribution ?  
3) What happens if you take  $Z _ N ^ \alpha = \max _ { 0 \leq n \leq N } \frac { | X _ { ( A - N ) } } { ( \Delta t ) \alpha }$  for  $\alpha$  expectations ?

## Exercise 3.

Consider the following one dimensional SDE  $d X ( t ) = \lambda X ( t ) \, d t + \mu X ( t ) \, d W ( t ) , \quad 0 \leqslant t \leqslant T ,$  - - (3.1)

$$X ( 0 ) = X _ 0 ,$$

(3.2)

and set  $T = 1 , \, \lambda = 2 , \, \mu = 1$  and  $X _ { 0 } = 1$ . Consider  $\{ Y _ { n } \} _ { n = 0 } ^ { N }$  the Euler-Maruyama approximation with At = T / N and set

$$e _ { \Delta t } ^ { s , p } : = ( \mathbb { E } [ | Y _ N - X ( T ) | ^ p ] ) ^ { 1 / p } \quad \text { f o r } p \geqslant 1 .$$

Consider various values of p and verify numerically that the Euler-Maruyama method satisfies

$$e _ { A t } ^ { s , p } \leqslant C _ p ( \Delta t ) ^ { 1 / 2 } \quad \text { f o r } p \geqslant 1 .$$

To evaluate  $\mathbb { E } [ | Y _ N - X ( T ) | ^ p ]$  you need to compute

i.e., the average over M\$ realizations of the random variables at time T = 1. For that:

1) take  $M = 1 0 ^ { 5 }$  independent discretized Brownian paths over  $[ 0 , 1 ]$  with  $\delta t = 2 ^ { - 1 0 } ,$   
2) for each path apply EM with  $\Delta t = 2 ^ l \delta t$ ,  $1 \leqslant l \leqslant 5$  and store the endpoint error (at  $t = T )$ ,  
3) take the mean over the error and then report the result ( $\Delta t$  versus  $e _ { \Delta t } ^ { S _ { A } p }$  in a loglog plot. Can you give an estimation of the constant  $C _ p$ ?

Consider now the following SDE

 $d X ( t ) = - \lambda X ( t ) \, d t + \mu d W ( t ) , \quad 0 \leqslant t \leqslant T ,$  -  $X ( 0 ) = X _ 0 .$ 

Verify that, due to the constant diffusion coefficient, the Euler-Maruyama method applied to (3.3) satisfies  $e _ { \Delta t } ^ { s , p } \leq C _ p \Delta t \quad \text { f o r } p \geqslant 1 .$ 

## Exercise 4.

Let us consider the stochastic basis  $( \Omega , \mathcal { A } , \mathbb { P } ; ( \mathcal { F } _ { t } ) _ { t \geq 0 } )$  and the following  $1 D$  autonomous SDE

X = b(A) + O(X), 160, 7. (4.1)

The stochastic  $\theta$ -method applied to (4.1) reads  $Y _ { n + 1 } = Y _ n + \theta \Delta t b ( Y _ { n + 1 } ) + ( 1 - \theta ) \Delta t b ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n$ 

Assume  $b , \sigma$  to satisfy a global Lipschitz condition and a linear growth bound.

1) Show that if  $\Delta t < \frac { 1 } { r _ { 0 } }$  the numerical solution is well defined (uniquely exists) Hint. You can show that the map  $\varphi ( x ) = \theta b ( x ) \Delta t + \gamma , \, \gamma = Y _ n + ( 1 - \theta ) b ( Y _ n ) \Delta t + \sigma ( Y _ n ) \Delta W _ n$  is contractive

2) Show that  $\exists C > 0$  independent of  $N$  and  $\Delta t :$  sup  $\mathbb { E } [ | Y _ n | ^ 2 ] \leqslant C$ 

$$on<N$$

Hint. multiply (4.2) by  $Y _ { n }$  and use the identity  $( Y _ { n + 1 } - Y _ { n } ) Y _ { n } = \frac { 1 } { 2 } Y _ { n + 1 } ^ { 2 } - \frac { 1 } { 2 } ( Y _ { n + 1 } - Y _ { n } ) ^ { 2 }$   
3) Assume further that  $b \in C ^ 2 ( \mathbb { R } )$  with bounded first and second derivatives. Prove that, for  $\theta \in [ 0 , 1 ] ,$  the stochastic \theta-method achieves strong order 1/2.