## Series 4 - September 30, 2026

## Exercise 1.

Let  $g \colon [ 0 , T ] \to \mathbb { R }$  be a continuous function and let  $b > 0$  and  $X _ 0 \in \mathrm { L } ^ 2 ( \Omega )$ . Compute the solution of the following SDE for  $t \in [ 0 , T ]$ 

dX(t) = -bX(t)dt + g(t)dW(t),  $X(0)=X_{0}.$ 

## Exercise 2.

Let  $A \in \mathbb { R } ^ { n \times n } , B \in \mathbb { R } ^ { n \times m }$  and solve the  $n$ -dimensional SDE for  $t \in [ 0 , T ]$ 

$$\mathrm { d } X ( t ) = A X ( t ) \mathrm { d } t + B \mathrm { d } W ( t ) ,$$

(2) )

with initial condition  $X ( 0 ) = X _ { 0 }$  and where  $W$  is an m-dimensional Brownian motion.

Hint. Generalize the one-dimensional case for which the solution is computable by the variation of constants method.

## Exercise 3.

For  $X _ 0 = ( X _ 0 ^ 1 \quad X _ 0 ^ 2 ) ^ \top \in ( L ^ 2 ( \Omega ) ) ^ 2$  , solve the system of SDEs for  $t \in [ 0 , T ]$ 

dX\_{1(t) = X\_{2}(t)dt + dW\_1(t), dX\_2(t) = X\_{1(t)dt + dW\_{2}(t), (0.1) )

with initial condition  $X ( 0 ) = X _ { 0 }$  and where  $W _ { 1 }$  and  $W _ { 2 }$  are two independent one-dimensional Brownian motions.

Hint. Rewrite (3.1) in the form  $\mathrm { d } X ( t ) = A X ( t ) \mathrm { d } t + B \mathrm { d } W ( t ) ,$  for  $A , B \in \mathbb { R } ^ { 2 \times 2 } ,$  or consider the processes

 $Y _ 1 ( t ) = X _ 1 ( t ) + X _ 2 ( t ) ,$   $Y _ 2 ( t ) = X _ 1 ( t ) - X _ 2 ( t ) .$  - (2)

## Exercise 4.

Let  $\xi$  be the solution of the SDE, for  $t < 1$ ,

 $d \xi _ t = - \frac { 1 } { 2 } \frac { \xi _ t } { 1 - t } d t + \sqrt { 1 - t } d B _ t$  -  $\xi _ 0 = x$ 

1) Find the solution of this equation and prove that it is a Gaussian process  
2) Compare the variance of  $\xi _ { t }$  with the corresponding variance of a Brownian bridge at time  $t$ . Is  $\xi$  a Brownian bridge?

## Exercise 5.

Consider the SDE

 $d \xi _ t = b ( \xi _ t , t ) d t + \sigma ( \xi _ t , t ) d W _ t$   $\xi _ 0 = x$  - (aa)

with the standard assumptions on  $b : \mathbb { R } ^ d \times \mathbb { R } _ + \to \mathbb { R } ^ d$ ,  $\sigma : \mathbb { R } ^ d \times \mathbb { R } _ + \to \mathbb { R } ^ { d \times m }$  (global Lipschitz and linear growth bound with constant M).

1) Suppose that  $\sigma$  is bounded, i.e.  $\exists k > 0$  such that  $\| \sigma ( x , t ) \| _ { F } \leqslant k ,$  for all  $x \in \mathbb { R } ^ { d } , t \geqslant 0$ . Show that for any  $T > 0$  there exists  $c _ T > 0$  such that for  $R$  large enough

## P(su |\_t>Re-ren,

i.e. the process has Gaussian tails.

Hint. use  $L ^ 1$  type bounds on  $| \xi _ t |$  on the set  $A = \left | \lim _ { 0 } ^ { t } \sigma ( \xi _ s , s ) d W _ s \right | \geq \rho \left \{$  and the following exponential martingale inequality to bound  $P ( A )$ : let  $G \in M ^ 2 ( [ 0 , T ] ; \mathbb { R } ^ { d \times m } )$  be s.t.

for all  $\theta \in \mathbb { R } ^ d$ , and  $I _ t = \int _ 0 ^ t G _ s d W _ s$ . Then

2) Show that sup  $| \xi _ t |$  has all exponential moments finite i.e.  $\mathbb { E } [ \exp \{ \lambda$  sup  $| \xi _ t | \} | < \infty$  for every  $\lambda > 0$ .

$$0\leq t\leq T
0<t<T$$

Moreover, there exists  $c ^ * > 0$  such that

for all  $c < c ^ *$ .

Hint. Use that for a positive random variable  $X$  with  $g \in C ^ 1 ( \mathbb { R } _ + , \mathbb { R } )$  we have  $\mathbb { E } [ g ( X ) ] = g ( 0 ) +$   $\int _ { 0 } ^ { \infty } g ^ { \prime } ( s ) P ( X \geqslant s ) d s$ 

3) Remove the assumption of boundedness for  $\sigma$ . Show that for every  $T > 0$ , there exists a constant  $c _ T > 0$  such that for R large enough

Hint. Write the stochastic differential of  $Y _ t = u ( \xi _ t )$  for  $u ( x ) = \log ( 1 + | x | ^ 2 )$  and observe that  $b ^ { \top } ( \xi _ { t } , t ) \nabla u ( \xi _ { t } ) , \, \sigma ( \xi _ { t } , t ) \sigma ^ { \top } ( \xi _ { t } , t ) : \nabla ^ { 2 } u ( \xi _ { t } ) , \, \sigma _ { \cdot , k } ( \xi _ { t } , t ) \cdot \nabla u ( \xi _ { t } ) \, k = 1 , . . . , m$  are all bounded functions.

## Exercise 6.

Let  $\lambda = 2 , \mu = 1$  and consider the stochastic differential equation

 $d X ( t ) = \lambda X ( t ) d t + \mu X ( t ) d W ( t ) , \quad 0 \leqslant t \leqslant T ,$   $X ( 0 ) = X _ 0 ,$  (6.1)

## and the Euler-Maruyama (EM) method for (6.1)

$$Y _ { n + 1 } = Y _ n + \lambda Y _ n \Delta t + \mu Y _ n ( W ( t _ { n + 1 } ) - W ( t _ n ) ) .$$

Equation (6.1) admits a unique closed-form solution and it is called Geometric Brownian motion.

1) Find the closed form solution for (6.1).

2) Compute a discretized Brownian path over  $[ 0 , 1 ]$  with  $\delta t = 2 ^ { - 8 }$  and compare the exact solution (on the discretized path) with the EM method (using the same Brownian path) with  $\Delta t = 2 ^ { 4 } \delta t , 2 ^ 2 \delta t$ .

## Exercise 7.

Consider the following Langevin dynamics

$$d X _ t = - \mu X _ t d t + \sigma d W _ t , \quad t \in [ 0 , T ] ,
X ( 0 ) = X _ 0 \in \mathbb { R }$$

with  $\mu , \sigma \in \mathbb { R }$ . Consider a uniform partition  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ N = T \}$  of size  $\Delta t$ . For the linear SDE (7.1), the Euler-Maruyama method produces the following recurrence

$$Y _ { n + 1 } = ( 1 - \mu \Delta t ) Y _ n + \sigma \Delta W _ n .$$

7.) (7)

1) Show that  $\mathbb { E } [ Y _ { n + 1 } ] = ( 1 - \mu \Delta t ) \mathbb { E } [ Y _ n ] ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ] \to e ^ { - \mu T } \mathbb { E } [ X _ 0 ] .$ 

## 2) Show that

 $\mathbb { E } [ Y _ { n + 1 } ^ 2 ] = ( 1 - \mu \Delta t ) ^ 2 \mathbb { E } [ Y _ n ^ 2 ] + \sigma ^ 2 \Delta t ,$  and deduce that, as  $\Delta t \rightarrow 0$  and  $N \rightarrow \infty$  with  $N \Delta t = T$  fixed,  $\mathbb { E } [ Y _ N ^ 2 ] \rightarrow e ^ { - 2 \mu T } \mathbb { E } [ X _ 0 ^ 2 ] + \frac { \sigma ^ 2 } { 2 \mu } ( 1 - e ^ { - 2 \mu T } ) .$ 

3) For  $\mu = 2 , \sigma = 0 . 1 , X _ 0 = 1 , T = 1$ , and  $M = 1 0 ^ 4$  , plot the weak error  $| \mathbb { E } [ Y _ N ] - \mathbb { E } [ X _ T ] | .$