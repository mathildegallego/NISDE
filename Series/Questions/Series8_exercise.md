## Series 8 - November 4, 2026

## Exercise 1.

Let  $Z$  be a standard normal random variable. Prove that, for all  $x \in [ 0 , \infty )$ ,

$$\mathbb { P } [ Z ] \geq x ] \geq \frac { x e ^ { - x ^ 2 } } { 4 } , \quad \mathbb { P } [ Z ] \in [ x , 2 x ] ] \geq \frac { x e ^ { - 2 x ^ 2 } } { 2 } .$$

## Exercise 2.

Consider the SDE on [0, 10]

$$d X ( t ) = - 1 0 \, \operatorname { s g n } ( X ( t ) ) | X ( t ) | ^ { 1 . 1 } d t + 4 \, d W ( t ) ,
X ( 0 ) = 0 .$$

This is an example of an SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous. Let  $\{ Y _ n \} _ { n = 0 } ^ { N }$  be the Euler-Maruyama approximation of (2.1), with time step  $\Delta t = 1 0 / N$ , given by  $Y _ { n + 1 } = Y _ n - 1 0 \text { s g n } ( Y _ n ) | Y _ n | ^ { 1 . 1 } \Delta t + 4 \Delta W _ n , \quad Y _ 0 = 0 ,$ 

where  $\Delta W _ n = W ( t _ { n + 1 } ) - W ( t _ n )$  and  $t _ n = n \Delta t$ .

1) Let  $b ( x ) = - 1 0 \text { s g n } ( x ) | x | ^ { 1 . 1 }$  be the drift coefficient of (2.1). Show that b has superlinear growth, in the sense that

$$\lim _ { | x | \rightarrow \infty } \frac { | b | ( x ) | } { | x | } = \infty .$$

2) Implement (2.2) for  $N = 1 , . . . , 5 0$ . For each value of N, use  $M = 1 0 ^ 4$  independent Monte Carlo samples to approximate  $\mathbb { E } [ | Y _ N | ]$ . Plot  $\mathbb { E } [ | Y _ N | ]$  as a function of N in semilogarithmic scale. Repeat the computation for  $N = 5 1 , 5 2 , 5 3 .$  What do you observe?

## Exercise 3.

Consider the SDE on [0, 1]

 $d X ( t ) = - X ( t ) ^ 5 d t + X ( t ) d W ( t ) ,$   $X ( 0 ) = 1 .$  \_an)

This is an example of an SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous. We denote by  $b ( x ) = - x ^ 5$  ,  $\sigma ( x ) = x$  the drift and diffusion coefficients of (3.1).

We recall the following numerical schemes for a scalar SDE

$$d X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) d W ( t ) .$$

The implicit Euler method is defined by  $Y _ { n + 1 } = Y _ n + \Delta t b ( Y _ { n + 1 } ) + \sigma ( Y _ n ) \Delta W _ n .$  . (8.2)

## The tamed Euler method is defined by

## The tamed Milstein method is defined by

where

$$Y _ { n + 1 } = Y _ n + \Delta \tilde { t } \tilde { b } ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n , \quad \bar { b } ( Y _ n ) = \frac { b ( Y _ n ) } { 1 + \Delta t | b ( Y _ n ) | } .
Y _ { n + 1 } = Y _ n + \Delta \bar { t } \tilde { b } ( Y _ n ) + \sigma ( Y _ n ) \Delta W _ n + \frac { 1 } { 2 } L ^ 1 \sigma ( Y _ n ) ( ( \Delta W _ n ) ^ 2 - \Delta t ) ,
L ^ 1 \sigma ( x ) = \sigma ( x ) \sigma ' ( x ) .$$

1) Show that the drift coefficient  $b ( x ) = - x ^ 5$  has superlinear growth, in the sense that

2) Prove that the coefficients  $b$  and  $\sigma$  satisfy the following monotonicity and locally Lipschitz conditions:

and

 $| \sigma ( x ) - \sigma ( y ) | \leqslant C _ { \text { l i p } } | x - y | , \quad \forall x , y \in \mathbb { R } ,$  -  $| b ( x ) - b ( y ) | ^ 2 \leqslant D ( 1 + | x | ^ q + | y | ^ q ) | x - y | ^ 2 , \quad \forall x , y \in \mathbb { R } ,$  (x) <C(1 + x 2). VaR, (3.8)

for suitable constants  $C _ { \max } , C _ { \text { l i p } } , D , C > 0$  and  $q , c > 0$ .

3) Starting from (3.2), (3.3), and (3.4), write explicitly the implicit Euler, tamed Euler, and tamed Milstein schemes for (3.1). In the implicit Euler method, write the nonlinear equation that has to be solved at each time step.  
4) Implement the three schemes obtained in the previous point and compare their root mean-square errors at final time. Use M = 5000 independent Brownian paths. Since the exact solution is not available, for each path compute a reference terminal value X\_mt, using the tamed Milstein method on the fine grid  $N _ { \mathrm { r e f } } = 2 ^ { 1 3 } , ~ \Delta t _ { \mathrm { r e f } } = T / N _ { \mathrm { r e f } } . ~ \mathrm { T h e n , ~ f o r }$  each coarser grid  $N = 2 ^ { 4 } , 2 ^ { 5 } , . . . , 2 ^ { 9 } , . . . , 2 ^ { 9 } ,$  compute the terminal value  $Y _ { N }$  at time  $T = 1$  using respectively the implicit Euler, tamed Euler, and tamed Milstein methods. In the implicit Euler method, solve the scalar nonlinear equation at each time step by Newton’s method, up to a prescribed tolerance. For each method, approximate  $( \mathbb { E } [ | X _ { \mathrm { r e f } } - Y _ { N } | ^ { 2 } ] ) ^ { 1 / 2 }$  by Monte Carlo and plot the three errors as functions of  $\Delta t = T / N$  in logarithmic scale.

## Exercise 4.

Consider the Langevin SDE on [0, 1]

 $d X ( t ) = ( X ( t ) - \| X ( t ) \| ^ 2 X ( t ) ) d t + d W ( t ) , \quad ( 4 . 1 )$   $X ( 0 ) = 0 ,$  where  $X ( t ) \in \mathbb { R } ^ { d }$  and  $W ( t )$  is a d-dimensional Brownian motion. This is an example of a multidimensional SDE with a drift coefficient which is superlinearly growing and non-globally Lipschitz continuous.

We recall the following numerical schemes for the multidimensional SDE

$$d X ( t ) = b ( X ( t ) ) d t + \sigma ( X ( t ) ) d W ( t ) .$$

The implicit Euler method is defined by

 $Y _ { n + 1 } = Y _ n + \Delta t b ( Y _ { n + 1 } ) + \sigma ( Y _ n ) \Delta W _ n .$  (2)

The tamed Euler method is defined by

 $Y _ { n + 1 } = Y _ n + \frac { \Delta b ( Y _ n ) } { 1 + \Delta t ( b ( V _ n ) ) } + \sigma ( Y _ n ) A W _ n .$  )

1) Show that the drift coefficient  $b ( x ) = x - \| x \| ^ { 2 } x$  has superlinear growth, in the sense that

Show also that b is not globally Lipschitz continuous.

2) Starting from (4.2) and (4.3), write explicitly the implicit Euler and tamed Euler schemes for (4.1). In the implicit Euler method, write the nonlinear equation that has to be solved at each time step.  
3) Set d = 10. Implement the two schemes obtained in the previous point and compare their root meansquare errors at final time. Use M = 5000 independent Brownian paths. Since the exact solution is not available, for each path compute a reference terminal value  $X _ { \mathrm { r e f } } ,$  using the tamed Euler method on the fine grid  $N _ { \mathrm { r e f } } = 2 ^ { 1 3 }$  ,  $\Delta t _ { \mathrm { r e f } } = T / N _ { \mathrm { r e f } }$ . Then, for each coarser grid  $N = 2 ^ { 4 } , 2 ^ 5 , . . . , 2 ^ 9$  , compute the terminal value  $Y _ N$  at time  $T = 1$  using respectively the implicit Euler and tamed Euler methods. In the implicit Euler method, solve the nonlinear equation at each time step by Newton’s method, up to a prescribed tolerance. For each method, approximate  $( \mathbb { E } [ \| X _ { \text { r e f } } - Y _ { N } \| ^ 2 ] ) ^ { 1 / 2 }$  by Monte Carlo and plot the two errors as functions of  $\Delta t = T / N$  in logarithmic scale.