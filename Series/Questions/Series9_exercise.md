## Series 9 - November 11, 2026

## Exercise 1.

Let  $\{ X _ { n } \} _ { n \geq 0 }$  be the approximation of SDE

$$d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W _ t , \quad t \in [ 0 , T ] ,$$

$$X ( 0 ) = X _ 0 ,$$

an

obtained employing the \theta-method with time step h. Given h and \theta, we say that the sequence {X\_{n}}\_{n20} is mean-square stable if

 $\lim \mathbb { E } [ X _ n ^ 2 ] = 0 .$  n- We define the stability domain as

$$S _ \theta = \left \{ ( p , q ) \in \mathbb { R } ^ 2 : p = h \lambda , \quad q = \sqrt { h } \mu , \quad \lim _ { n \rightarrow \infty } \mathbb { E } [ X _ n ^ 2 ] = 0 \right \} .$$

i) Compute the stability domain  $S _ { \theta }$  for all  $\theta \in [ 0 , 1 ]$  and plot it for  $\theta = 0 , 1 / 2 , 1$  choosing the axes  $x = h \lambda$  and  $y = h \mu ^ 2$ .

ii) Find a condition on h such that the \theta-method is mean-square stable.

iii) Show that \$S\_0}]{}(021, \$8\_{0}=S-for-21,  $S_{0}>S$ for{}{\theta}<1,

where S is defined as the region of asymptotic stability of (3.1). iv) Show that if the  $\theta$ -method is mean-square stable then  $\lim _ { n \rightarrow \infty } X _ { n } = 0$  in probability.

## Exercise 2.

Consider the linear SDE in R^d:

 $d X _ t = F X _ t d t + G X _ t d B _ t , \quad t > 0 , \quad X _ 0 = x _ 0 , \quad ( 2 . 1 )$  where  $B _ t$  is a one-dimensional Brownian motion,  $F , G \in \mathbb { R } ^ { d \times d }$  are commuting, diagonalizable matrices (i.e., they are simultaneously diagonalizable, i.e.  $\exists V \in \mathbb { C } ^ { d \times d }$  invertible s.t.  $F = V D _ { F } V ^ { - 1 } , \, G = V D _ { G } V ^ { - 1 } ,$  with  $D _ { F } ,$   $D _ { G }$  diagonal ).

1) Show that the solution of (2.1) is given by:

$$X _ t = \exp \left ( ( F - \frac { 1 } { 2 } G ^ 2 ) t + G B _ t \right ) x _ 0$$

2) Assume that all the eigenvalues of  $F - \frac { 1 } { 2 } G ^ 2$  have negative real parts. Show that the solution is exponentially asymptotically stable.  $H i n t :$  Make a change of variables  $Y _ { t } = V ^ { - 1 } X _ { t }$  and show asymptotic stability for  $Y _ { t } .$ 

3) Find the condition on F and G under which the solution is exponentially mean square stable.  
4) Analyze the mean square stability of the stochastic \theta-scheme for the SDE (2.1). Use complex numbers for the eigenvalues.

## Exercise 3.

Let  $\{ X _ n \} _ { n \geq 0 }$  be the approximation of SDE  $d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W _ t , \quad t \in [ 0 , T ] ,$   $X ( 0 ) = X _ 0 ,$  (a)

obtained employing the stochastic  $\theta$ -method with time step  $\Delta t$ . Consider  $T = 5 0 0 , \, X _ 0 = 1 , \, \lambda = - 1 . 1 , \, \mu = 1 .$  For  $\theta = 0 , 1 / 2 , 1 ,$  simulate  $\mathbb { E } [ X _ { n } ^ { 2 } ]$  for  $\Delta t = 2$  and comment the results.

## Exercise 4.

Study the mean-square and asymptotic stability of the simplified weak \theta-scheme: -  $Y _ { n + 1 } = Y _ n + \theta \mu Y _ { n + 1 } \Delta t + ( 1 - \theta ) \mu Y _ n \Delta t + \sigma Y _ n \Delta \hat { W } _ n$ 

where  $\Delta \hat { W } _ n$  is a r.v. such that  $\mathbb { P } ( \Delta \hat { W } _ n = \pm \sqrt { \Delta t } ) = \frac { 1 } { 2 }$ .