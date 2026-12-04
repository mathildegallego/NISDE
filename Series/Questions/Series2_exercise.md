## Series 2 - September 16, 2026

## Exercise 1.

Let  $B$  be a real Brownian motion on a filtered probability space  $( \Omega , \mathcal { F } , \mathbb { P } , \{ \mathcal { F } \} _ { t \geq 0 } )$  and  $\pi = \{ t _ { 0 } , . . . , t _ { m } \}$  with  $0 \leqslant s = t _ 0 < t _ 1 \cdots < t _ m = t$  be a partition of the interval  $[ s , t ]$ , with  $| \pi | = \max _ { 0 \leq k \leq m - 1 } | t _ { k + 1 } - t _ k |$ . For  $p \geqslant 1$  , let

## V\_2}()\_0\_ni-inf

1) Show that

$$\lim _ { | \pi \rightarrow 0 ^ + } V _ { s , t } ^ 2 ( B , \pi ) = t - s \quad \text { i n } L ^ 2 .$$

2) Show that  $\lim _ { s , t } V _ { s , t } ^ 1 ( B , \pi ) = \infty$  a.s.  $\forall t > s$ , i.e. the paths of a Brownian motion do not have finite 0 variation in any time interval a.s.

## Exercise 2.

Consider a Brownian motion  $B$  on a filtered probability space  $\left ( \Omega , \mathcal { F } , P , ( \mathcal { F } _ { t } ) _ { t > 0 } \right )$ . Show that 1) for every  $0 \leqslant s < t$  the r.v.  $B _ { t } - B _ { s }$  is independent of  $B _ { u } , \, \forall u \leqslant s ;$ 

2) B is a Gaussian process.

Hint. To show that a stochastic processes  $\{ X _ { t } \} _ { t \in [ 0 , \infty ) }$  is Gaussian it is enough to show that for any  $t _ { 1 } , t _ { 2 } , . . . , t _ { m } \in$   $\mathbb { R } ^ { + }$  and any  $\alpha _ { 1 } , \alpha _ { 2 } , . . . , \alpha _ { m } \in \mathbb { R }$  the random variable  $Z = \sum _ { i = 1 } ^ { m } \alpha _ { i } X _ { t _ { i } }$  is Gaussian.

## Exercise 3.

The family of Haar functions  $\{ h _ k \} _ { k \geq 0 }$  is defined for  $0 \leqslant t \leqslant 1$  as

and for  $2 ^ { n } \leqslant k < 2 ^ { n + 1 }$  with  $n = 1 , 2 , . . .$  as

h(t)=1 0

The system of Haar functions  $\{ h _ k \} _ { k \geq 0 }$  is orthonormal and complete in  $\mathrm { L } ^ 2 ( 0 , 1 )$ . From the Haar functions one can define the family of Schauder functions  $\{ s _ k \} _ { k \geq 0 }$  as  $s _ k ( t ) = \langle \chi _ { [ 0 , t ] } , h _ k \rangle$  for  $0 \leqslant t \leqslant 1$ , where  $\{ h _ k \} _ { k \geq 0 }$  are the Haar functions and  $\langle \cdot , \cdot \rangle$  is the inner product in  $\mathrm { L } ^ { 2 } ( 0 , 1 ) .$ 

Consider the stochastic process

$$W ( t ) = \sum _ { k = 0 } ^ { \infty } \xi _ k s _ k ( t ) ,$$

where  $\{ \xi _ k \} _ { k \geq 0 }$  is a sequence of independent standard Gaussian random variables  $\xi _ k \sim N ( 0 , 1 )$ .

1) Show that  $E [ W ( t ) W ( s ) ] = \min \{ r , t \}$  for all  $0 \leqslant r , t \leqslant 1$ .  
2) Show that W(t) is actually a Brownian motion. Equation (3.1) is the Lévy-Ciesielski construction of the Brownian motion.

## Exercise 4.

The family of Schauder functions  $\{ s _ k \} _ { k \geq 0 }$  is defined for  $0 \leqslant t \leqslant 1$  as  $s _ { k } ( t ) = \langle \chi _ { [ 0 , t ] } , h _ k \rangle$  , where  $\{ h _ k \} _ { k \geq 0 }$  are the Haar functions and  $\langle \cdot , \cdot \rangle$  is the inner product in  $\mathrm { L } ^ { 2 } ( 0 , 1 ) .$  Let  $W ( t ) = \sum _ { k = 0 } ^ { \infty } \xi _ { k } s _ { k } ( t )$  be the Lévy-Ciesielski expansion of a Brownian motion, where {\xi\_k}}\_k20 is a sequence of independent standard Gaussian random variables  $\xi _ k \sim N ( 0 , 1 )$ .

 $i ) \,$  Show that there exists a constant  $C > 0$  such that for all  $k \geqslant 2$  it holds

$$P ( | \xi _ k | > 4 \sqrt { \log k } ) \leqslant C k ^ { - 4 } ,$$

and deduce that almost surely there exists a positive integer  $\bar { k }$  such that for all  $k > \bar { k }$  it holds  $| \xi _ { k } | \leqslant 4 \sqrt { \log k } .$ 

Hint. Apply Borel–Cantelli lemma.

$$i i )$ Prove that the series $W ( t )$ converges uniformly for $t \in [ 0 , 1 ] .$$

Hint. You can follow these steps where C > 0 is a positive constant.

a) Show that almost surely for  $n$  big enough  $\max _ { 2 ^ n \leq k < 2 ^ { n + 1 } } | \xi _ k | \leqslant C 2 ^ { - 4 }$ .  
b) Show that  $\sum _ { k = 2 n } ^ { 2 n + 1 } | s _ k ( t ) | \leq 2 ^ { - \frac { n - 1 } { 2 } }$ .  
c) Show that for  $m$  big enough  $\sum _ { k = 2 m } ^ { \infty } | \xi _ k | | s _ k ( t ) | \leqslant C \sum _ { n = m } ^ { \infty } 2 ^ { - \frac { 1 } { 4 } }$ .

## Exercise 5.

(Brownian bridge) Let T > 0 and consider the interval (0, T]. A Brownian bridge is a standard Gaussian process  $( Z ( t ) , 0 \leqslant t \leqslant T )$  such that

$$\text { C o v } ( Z ( t ) , Z ( s ) ) = \text { m i n } \{ s , t \} - \frac { s t } { T } .$$

Let  $( B ( t ) , 0 \leqslant t \leqslant T )$  be a standard Brownian motion.

i) Show that  $Z ( t ) = B ( t ) - \frac { t } { T } B ( T )$  is a Brownian bridge.

In some applications it is useful to construct a modified Wiener process  $( X ( t ) , 0 \leqslant t \leqslant T )$  for which all sample paths satisfy  $X ( 0 ) = x$  and  $X ( T ) = y$  for some  $x , y \in \mathbb { R }$ .

ii) Using the Brownian bridge, construct such a Gaussian process with  $\mathbb { E } [ X ( t ) ] = x - \frac { t } { T } ( x - y ) \quad \text { a n d } \quad \text { C o v } ( X ( t ) , X ( s ) ) = \min \{ s , t \} - \frac { s t } { T } .$   $i i i )$  Simulate the stochastic process  $( X ( t ) , 0 \leqslant t \leqslant 2 )$  constructed in point  $i i )$  with  $X ( 0 ) = 1$  and  $X ( 2 ) = 2 .$  Use different step sizes  $\Delta t = 2 ^ { - 4 } , 2 ^ { - 6 } , 2 ^ { - 8 }$  and approximate  $\mathbb { E } [ X ( t ) ]$  over  $M = 2 0 , 2 0 0 , 2 0 0 0$  trajectories.

## Exercise 6.

In some circumstances, we compute a discretized Brownian path  $\{ t _ i , W _ i \} _ { i = 0 } ^ L$  with  $\Delta = t _ { i + 1 } - t _ i$  and then wish to refine the discretization; that is, to compute values for the path at one or more times in between the set  $\{ t _ { i } \} _ { i = 0 } ^ { L }$  To be specific, suppose we need a new value  $W _ { i + 2 }$  , to represent the path at time  $t _ { i + 2 } : = \frac { 1 } { 2 } ( t _ { i } + t _ { i + 1 } )$ .

To be consistent, the new r.v.  $W \left [ t _ { i + \frac { 1 } { 2 } } \right ]$  has to satisfy all the properties of Brownian motion.

## 1) Show that

 $W \left ( t _ { i + \frac { 1 } { 2 } } \right ) = \frac { 1 } { 2 } ( W ( t _ i ) + W ( t _ { i + 1 } ) ) + Y _ { i + \frac { 1 } { 2 } } , \quad \text { w h e r e } Y _ { i + \frac { 1 } { 2 } } \sim N \left ( 0 , \frac { 1 } { 4 } \Delta t \right )$  with  $Y _ { i + 1 }$  independent of all other r.v. used to create the path, guarantees all the properties of a Brownian motion.

2) Generalize the formula (6.1) to the case where, given  $W ( t _ i )$  and  $W ( t _ { i + 1 } )$  , a value is needed for  $W ( t _ i + \alpha \Delta t )$  for some  $\alpha \in ( 0 , 1 )$ .  
3) Simulate a Brownian motion Wt, where  $t \in [ 0 , 4 ]$  for a mesh of  $N = 1 0 1$  points, hence  $h = 4 \cdot 1 0 ^ { - 2 }$ . Refine  $W$  with 201 points for  $\alpha = \frac { 1 } { 4 } , \frac { 1 } { 2 }$  using the formula point 2) and for each value of  $\alpha$  plot  $W$  and its refinement.