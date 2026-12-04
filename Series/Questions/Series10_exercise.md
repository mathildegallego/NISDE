## Series 10 - November 18, 2026

## Exercise 1.

A numerical method for an SDE

$$d X ( t ) = f ( X ( t ) ) d t + g ( X ( t ) ) d W ( t ) , \quad 0 \leqslant t \leqslant T ,$$

(1.1)  $X ( 0 ) = X _ 0 ,$ 

is said to have a weak order of convergence r if there exists a constant C such that

$$\max _ { 0 \leq n \leq N } | \mathbb { E } [ p ( Y _ n ) ] - \mathbb { E } [ p ( X ( t _ n ) ) ] | \leq C ( \Delta t ) ^ r ,$$

with  $N = T / \Delta t$  and for every sufficiently smooth test function  $p$ . Consider the following one dimensional SDE  $d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W ( t ) , \quad 0 \leqslant t \leqslant T ,$  -  $X ( 0 ) = X _ 0 ,$  (1.2)

with  $\lambda = 2 , \mu = 1$  , and  $e _ { \Delta t } ^ { \mathbf { q } } : = | \mathbb { E } ( X ( T ) ) |$  and verify numerically that the Euler-Maruyama method satisfies  $e _ { \Delta t } ^ { w } \leqslant C \Delta t .$ 

## Exercise 2.

Consider the modified Euler-Maruyama method given by  $X _ { n + 1 } = X _ n + f ( t _ n , X _ n ) h + g ( t _ n , X _ n ) \xi _ n ,$  (2.1) where  $\{ \xi _ { n } \} _ { n \geq 0 }$  is a sequence of independent random variables such that  $\xi _ { n }$  is independent of  $X _ { n }$  for all  $n$  and  $\mathbb { E } [ \xi _ n ] = 0 , \quad \mathbb { E } [ \xi _ n ^ 2 ] = h , \quad \mathbb { E } [ \xi _ n ^ 3 ] = 0 , \quad \mathbb { E } [ \xi _ n ^ 4 ] = \mathcal { O } ( h ^ 2 ) .$ 

Since  $\mathbb { E } [ \xi _ n ^ \ell ] = \mathbb { E } [ \Delta W _ n ^ \ell ]$  for  $\ell = 1 , 2 , 3$  and  $\mathbb { E } [ \xi _ n ^ 4 ]$  is bounded, then it is possible to prove that this method has weak order 1.

 $i )$  Give an example of discrete random variables  $\xi _ { n }$  satisfying the hypotheses above.  $i i )$  Verify numerically that this method has weak order 1. Set  $f ( x ) = \lambda x$  with  $\lambda = 2 , \, g ( x ) = \mu x$  with  $\mu = 0 . 1 , X _ 0 = 1$  and  $T = 1$ . Choose different step sizes  $h = 2 ^ { - i }$  with  $i = 4 , . . . , 1 0$  and approximate the expectations of the weak error via using  $M = 1 0 ^ 4$  realizations of  $\{ \xi _ n \} _ { n \geq 0 }$ .

## Exercise 3.

Consider the following geometric Brownian motion

 $d X _ t = \mu X _ t d t + \sigma X _ t d W _ t , \quad t \in [ 0 , T ] ,$   $X ( 0 ) = X _ 0 \in \mathbb { R }$  - - (a) with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$ . For the linear SDE (3.1), the Euler-Maruyama method produces the recurrence  $Y _ { n + 1 } = ( 1 + \mu \Delta t + \sigma \Delta W _ n ) Y _ n , \quad n = 0 , \dots , N - 1 .$ 

1) Noting that  $\Delta W _ { n }$  is independent of  $Y _ { n } ,$  take the expected values to show that  $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 + \mu \Delta t ) \mathbb { E } [ Y _ n ] .$ 

Considering the limit  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed, show that  $\mathbb { E } [ Y _ N ] \to e ^ { \mu T } \mathbb { E } [ X _ 0 ] , \ N \to \infty$ 

## 2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( ( 1 + \mu \Delta t ) ^ 2 + \sigma ^ 2 \Delta t ) \mathbb { E } [ Y _ n ^ 2 ]$  and, hence under  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  , one has that  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { ( 2 \mu + \sigma ^ 2 ) T } \mathbb { E } [ X _ 0 ^ 2 ] , \ N \to \infty .$  3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1 , M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ]$ .

## Exercise 4.

Consider the following Langevin dynamics

 $d X _ t = - \mu X _ t d t + \sigma d W _ t , \quad t \in [ 0 , T ] ,$  (1)  $X ( 0 ) = X _ 0 \in \mathbb { R }$ 

(4.2)

with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$ . For the linear SDE (4.1), the Euler-Maruyama method produces the following recurrence

$$Y _ { n + 1 } = ( 1 - \mu \Delta t ) Y _ n + \sigma \Delta W _ n .$$

1) Show that

 $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 - \mu \Delta t ) \mathbb { E } [ Y _ n ] ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ] \to e ^ { - \mu T } \mathbb { E } [ X _ 0 ] .$ 

## 2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,

 $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \mathbb { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$  .

3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1 ,$  and  $M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ] | .$ 

## Exercise 5.

Consider the SDE

$$d X _ t = a ( t , X _ t ) d t + b ( t , X _ t ) d W _ t , \quad X ( 0 ) = X _ 0 , \quad ( 5 . 1 )$$

where  $a : \mathbb { R } \times \mathbb { R } \to \mathbb { R } , \, b \in \mathcal { C } ^ 1 ( \mathbb { R } \times \mathbb { R } ; \mathbb { R } ) ,$  are Lipschitz in the spatial variable, uniformly in  $t ,$  with constant  $L$  and satisfy the linear-growth bound property.

Let  $\{ Y _ n \} _ { n \geq 0 }$  be the approximation of (5.1) defined by the following method -  $Y _ { n + 1 } = Y _ n + \hat { a } ( t _ { n + 1 } , Y _ { n + 1 } ) \Delta t + b ( t _ { n + 1 } , Y _ { n + 1 } ) \xi _ n \quad ( 5 . 2 )$ 

where  $\mathbb { P } ( \xi _ n = \pm \sqrt { \Delta t } ) = \frac { 1 } { 2 }$  and  $\hat { a } = a - b b '$ .

1) Assume that  $\hat { a } = a - b b ^ { \prime }$  is Lipschitz in the spatial variable, uniformly in  $t ,$  with constant  $L .$  Show that there exists a unique solution of (5.2) for  $L ( \Delta t + \sqrt { \Delta t } ) < 1 .$   
2) Show numerically that (5.2) is converging to (5.1) weakly, while it is not the case for the method (5.2) with  $\widehat { a }$  replaced by  $a$ . To do so, you can apply (5.2) to a geometric Brownian motion with a scalar  $\mu = - 1$  in the drift, a scalar  $\sigma = 0 . 3$  in the diffusion,  $X _ { 0 } = 1$  and approximate the average with  $M = 1 0 ^ 5$  realizations.  
3) Assume that (5.2) and (5.1) have bounded  $p$ -moments with  $p \geqslant 2$ . Show that (5.2) is is weakly convergent of order 1.