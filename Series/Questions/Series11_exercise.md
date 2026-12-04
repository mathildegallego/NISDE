## Series 11 - November 25, 2026

## Exercise 1.

Let  $\{ W _ { s } \} _ { s \geq 0 }$  be a one-dimensional Wiener process and let  $b$  and  $\sigma$  be sufficiently smooth and regular functions. For every starting point  $( t , x ) \in [ 0 , T ] \times \mathbb { R } ,$  let  $X ^ { t , x }$  be the diffusion process defined by  $d X _ s ^ { t , x } = b ( s , X _ s ^ { t , x } ) \, d s + \sigma ( s , X _ s ^ { t , x } ) \, d W _ s , \qquad s \in [ t , T ] , \qquad X _ t ^ { t , x } = x .$ 

We consider the following linear parabolic PDE with a reaction term and a forcing term:

\_ (t, x)+ L(t, x) = (t, x u(t, x) + f(t, x) = 0, (t, x) (T) R

where  $L$  is the generator associated with (1.1),  $\varphi \in \mathcal { C } ^ 2 ( \mathbb { R } )$  is the terminal condition,  $c \in \mathcal { C } ^ { 2 , 1 } ( \mathbb { R } , [ 0 , T ] )$  is the reaction coefficient, and  $f \in \mathcal { C } ^ { 2 , 1 } ( \mathbb { R } , [ 0 , T ] )$  is the forcing term.

The solution of this PDE has a probabilistic representation in terms of the diffusion  $X ^ { t , x }$  and two auxiliary processes  $Y ^ { t , x }$  and  $Z ^ { t , x } .$  The process  $Y ^ { t , x }$  is associated with the reaction coefficient  $c ,$  while the process  $Z ^ { t , x }$  is associated with the forcing term f. More precisely, we define

) By the Feynman-Kac formula,

$$u ( t , x ) = \mathbb { E } \left [ \varphi ( X _ T ^ { t , x } ) Y _ T ^ { t , x } + Z _ T ^ { t , x } \right ] .$$

Thus, for a fixed point (t,x), one can approximate the value of the PDE solution by simulating many independent copies of the triplet  $( X ^ { t , x } , Y ^ { t , x } , Z ^ { t , x } )$  , computing  $\varphi ( X _ { T } ^ { t , x } ) Y _ { T } ^ { t , x } + Z _ { T } ^ { t , x }$  for each realization, and taking the empirical average.

In the following, we let  $X ^ { t , x }$  be an Ornstein-Uhlenbeck process with

$$b ( x ) = \theta ( \mu - x ) , \qquad \sigma ( x ) = \sigma ,$$

where  $\theta > 0$  ,  $\mu \in \mathbb { R }$  , and  $\sigma > 0$ . In this context, the PDE (1.2) takes the form

$$\int \partial _ t u ( t , x ) + \theta ( \mu - x ) \partial _ x u ( t , x ) + \frac { 1 } { 2 } \sigma ^ 2 \partial _ { x x } u ( t , x ) - c ( t , x ) u ( t , x ) + f ( t , x ) = 0 , \quad ( t , x ) \in [ 0 , T ) \times \mathbb { R } ,
\left \{ u ( T , x ) = \varphi ( x ) , \quad x \in \mathbb { R } , \right .$$

where  $c ( t , x )$  ,  $f ( t , x )$  and  $\varphi ( x )$  are specified throughout the exercise.

1) Let  $c ( t , x ) = 1 , \, f ( t , x ) = 0$  and  $\varphi ( x ) = \cos ( x )$ . Use the Feynman–Kac formula to compute the explicit solution of (1.4).  
2) Let  $c ( t , x ) = \cos ^ 2 ( x )$ ,  $f ( t , x ) = e ^ { T - t } [ ( 1 + 2 \theta + \cos ^ 2 ( x ) ) x ^ 2 - 2 \theta \mu x - \sigma ^ 2 ]$ , and  $\varphi ( x ) = x ^ 2$ . Use the Feynman-Kac formula to represent the solution u(t, x) in terms of the solution of (1.1) only.  
3) Let  $c ( t , x ) = \cos ^ 2 ( x )$ ,  $f ( t , x ) = e ^ { T - t } [ ( 1 + 2 \theta + \cos ^ 2 ( x ) ) x ^ 2 - 2 \theta \mu x - \sigma ^ 2 ]$ , and  $\varphi ( x ) = x ^ 2$ . Let  $\Delta t =$   $( T - t ) / N , t _ n = t + n \Delta t$ , for  $n = 0 , . . . , N$ , and consider the Euler-Maruyama discretization of (1.3)

$$\int X _ { n + 1 } = X _ n + \theta ( \mu - X _ n ) \Delta t + \sigma \Delta W _ n , \quad X _ 0 = x ,$$

Ykin on (Kni)\_nt, Y\_{0}=1, Z n=Z n + f (n,X{ni) \_nt.  $Z_{0}=0,$ 

where  $\Delta W _ n = W _ { t _ { n + 1 } } - W _ { t _ n }$ , and where  $X _ n , Y _ n , Z _ n$  approximate  $X _ { t _ n } ^ { t , x } , Y _ { t _ n } ^ { t , x } , Z _ { t _ n } ^ { t _ n } ,$  respectively. Define the weak error associated with the test function  $\phi ( x , y , z ) = x ^ 2 y + z$  as

$$e _ { \Delta t } ^ { n } ( t , x ) = | \mathbb { E } [ \phi ( X _ N , Y _ N , Z _ N ) ] - u ( t , x ) | .$$

Given that the solution of the PDE is given by  $u ( t , x ) = e ^ { T - t } x ^ 2$  , verify numerically that the Euler- Maruyama scheme has weak order 1. For this experiment, you can use  $T = 1 , \quad t = 0 , \quad x = 1 , \quad \theta = 2 , \quad \mu = 0 . 5 , \quad \sigma = 0 . 3 ,$  and  $\Delta t = 2 ^ { - k }$  , for  $k = 2 , \dots , 1 0$ .

## Exercise 2.

Consider the Ornstein-Uhlenbeck process

$$d X _ t = \theta ( \mu - X _ t ) \, d t + \sigma \, d W _ t , \qquad X _ 0 = x _ 0 , \quad t \in [ 0 , T ] ,$$

and the quantity

$$P = \mathbb { E } [ X _ T ] .$$

For  $\Delta t = T / N ,$  consider the Euler–Maruyama scheme

$$X _ { n + 1 } ^ { A t } = X _ n ^ { A t } + \theta ( \mu - X _ n ^ { A t } ) \Delta t + \sigma \Delta W _ n , \qquad X _ 0 ^ { A t } = x _ 0 ,$$

and denote

$$P _ { A t } ^ { E M } = \mathbb { E } \left [ X _ { N } ^ { \Delta t } \right ] .$$

1) Assuming that the Talay-Tubaro (TT) weak error expansion holds,

$$P _ { \Delta t } ^ { E M } - P = A _ 1 \Delta t + A _ 2 \Delta t ^ 2 + A _ 3 \Delta t ^ 3 + O ( \Delta t ^ 4 ) ,$$

write the order 2 Talay-Tubaro extrapolation based on  $P _ { \Delta t } ^ { E M }$  and  $P _ { 2 L M } ^ { E M }$ .

2) Apply the idea recursively to construct a weak order 3 approximation from  $P _ { A t } ^ { E M } , P _ { 2 L t } ^ { E M } ,$  and  $P _ { 4 , A t } ^ { E M } .$  3) Verify the convergence rates numerically using the Euler-Maruyama method. Use  $T = 1 , \quad x _ 0 = 1 , \quad \theta = 1 . 3 , \quad \mu = 0 . 5 , \quad \sigma = 0 . 3 ,$ 

$$\Delta t = 2 ^ { - k } , \quad k = 2 , \dots , 5 , \quad M = 5 \cdot 1 0 ^ 7 .$$

For each  $\Delta t ,$  estimate  $P _ { \Delta t } ^ { E M } , \, P _ { 2 A t } ^ { E M } ,$  and  $P _ { 4 , M } ^ { E M q }$  by Monte Carlo simulation of the Euler-Maruyama method. Since the Talay-Tubaro extrapolated errors are much smaller than the Euler-Maruyama error, the Monte Carlo error must be sufficiently small in order to observe the expected convergence rates. This is why a large value of M is used.

Moreover, since the Talay-Tubaro estimators are linear combinations of Euler approximations, use the same Brownian path for the schemes with timesteps At, 2At, and 4At, by summing fine increments to obtain the coarse increments. That is, if

$$\Delta W _ 0 , . . . , \Delta W _ { N - 1 }$$

are the increments used for the scheme with timestep At, then use

$$\Delta \widetilde { W } _ j = \Delta W _ { 2 j } + \Delta W _ { 2 j + 1 } , \quad j = 0 , \dots , \frac { N } { 2 } - 1 ,$$

for the scheme with timestep 2At, and

$$\Delta \widetilde { W } _ j = \Delta W _ { 4 j } + \Delta W _ { 4 j + 1 } + \Delta W _ { 4 j + 2 } + \Delta W _ { 4 j + 3 } , \quad j = 0 , \dots , \frac { N } { 4 } - 1 ,$$

for the scheme with timestep 4At. Plot the weak errors in log-log scale and report the observed convergence rates.

## Exercise 3.

(Implementation of the Milstein–Talay scheme and weak order). Let  $f , g \colon \mathbb { R } \to \mathbb { R }$  satisfy the assumptions for existence and uniqueness of the solution of an SDE and consider the following SDE on [0, T]

with initial condition  $X ( 0 ) = X _ 0$ . Then, consider the scheme

 $d X ( t ) = f ( X ( t ) ) d t + g ( X ( t ) ) d W ( t ) ,$  - - (3.1)  $X _ { n + 1 } = X _ n + f ( X _ n ) h + g ( X _ n ) \Delta W _ n + g ' ( X _ n ) g ( X _ n ) I _ n ( 1 , 1 )$   $+ ( f ' ( X _ n ) f ( X _ n ) + \frac { 1 } { 2 } f ' ' ( X _ n ) g ^ 2 ( X _ n ) ) \frac { h ^ 2 } { 2 } + f ' ( X _ n ) g ( X _ n ) I _ n ( 1 , 0 )$ 

where

## Ann- 2 Pagnos. An.ni- P Parophomst ro.n- f Pamropantos.

Let {\xi\_{n}\_n20 be a sequence of i.i.d. discrete random variables defined by

$$P ( \xi _ n = - \sqrt { 3 } ) = \frac { 1 } { 6 } , \quad P ( \xi _ n = 0 ) = \frac { 2 } { 3 } , \quad P ( \xi _ n = + \sqrt { 3 } ) = \frac { 1 } { 6 } .$$

Denoting  $\chi _ { n } = \xi _ { n } h ^ { 1 / 2 } ,$  the derivative-free scheme associated with (3.2) is defined as

 $Z _ 1 = X _ n + f ( X _ n ) h + g ( X _ n ) \chi _ n ,$   $Z _ 2 ^ { \pm } = X _ n + f ( X _ n ) h \pm g ( X _ n ) \sqrt { h } ,$   $X _ { n + 1 } = X _ n + \frac { 1 } { 2 } ( f ( Z _ 1 ) + f ( X _ n ) ) h + \frac { 1 } { 4 } ( g ( Z _ 2 ^ + ) + g ( Z _ 2 ) + 2 g ( X _ n ) ) \chi _ n$  1(2)(2)(b).

We remark that under additional assumptions on f and g it can be shown that the above schemes have weak order 2.

Set now  $f ( x ) = \lambda x + c , \qquad g ( x ) = \mu x ,$ 

with  $\lambda = 2 , \mu = 0 . 1 , \, c = 1 , \, X _ 0 = 1$  and  $T = 1$ . First, find an explicit expression for  $\mathbb { E } [ X _ T ]$ . Then verify numerically that the schemes (3.2) (computed using the Brownian increments and the iterated stochastic integrals appearing above) and (3.3) (computed using the random variables (\chi\_n)n) have weak order 2. Choose different step sizes  $h = 2 ^ { - i }$  with  $i = 1 , . . . , 5$  and approximate the expectations corresponding to the test function  $\phi ( x ) = x ,$  using  $M = 1 0 ^ 4$  independent realizations for each scheme.