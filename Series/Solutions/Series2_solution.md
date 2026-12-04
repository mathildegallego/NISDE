## Series 2 - September 16, 2026

## Exercise 1.

Let  $B$  be a real Brownian motion on a filtered probability space  $( \Omega , \mathcal { F } , \mathbb { P } , \{ \mathcal { F } \} _ { t \geq 0 } )$  and  $\pi = \{ t _ { 0 } , . . . , t _ { m } \}$  with  $0 \leqslant s = t _ 0 < t _ 1 \cdots < t _ m = t$  be a partition of the interval  $[ s , t ]$ , with  $| \pi | = \max _ { 0 \leq k \leq m - 1 } | t _ { k + 1 } - t _ k |$ . For  $p \geqslant 1 , \text { l e t }$ 

1) Show that

Jim V2 (B, x) = t – a in L 2.

2) Show that  $\lim _ { s \rightarrow t } V _ { s , t } ^ 1 ( B , \pi ) = \infty$  a.s.  $\forall t > s$ , i.e. the paths of a Brownian motion do not have finite 0 variation in any time interval a.s.

## Solution

1) We have  $\sum _ { k = 0 } ^ { m - 1 } ( t _ { k + 1 } - t _ { k } ) = ( t _ { 1 } - s ) + ( t _ { 2 } - t _ { 1 } ) + \cdots + ( t - t _ { m - 1 } ) = t - s$  so we can write

We must prove that  $E \left [ ( V _ { s , t } ^ 2 ( B , \pi ) - ( t - s ) ) ^ 2 \right ] \rightarrow 0$  as  $| \pi | \rightarrow 0$ . Note that the random variables  $v _ k = ( B _ { t _ { k + 1 } } - B _ { t _ k } ) ^ 2 - ( t _ { k + 1 } - t _ k ) , \ k = 0 , . . . , m - 1$  are mutually independent (the increments of a Brownian motion over disjoint intervals are independent) and centered; therefore, if h \neq k we have  $\mathbb { E } \left ( \left [ \left ( B _ { t _ { h } + 1 } - B _ { t _ { h } } \right ) ^ { 2 } - \left ( t _ { h + 1 } - t _ { h } \right ) \right ] \left [ \left ( B _ { t _ { k + 1 } } - B _ { t _ { k } } \right ) ^ { 2 } - \left ( t _ { k + 1 } - t _ { k } \right ) \right ] \right )$  = 0.

so that

$$= \sum _ { k = 0 } ^ { n - 1 } \mathbb { E } \left ( \left ( B _ { k , 1 } - B _ { k , 1 } \right ) ^ 2 - ( k _ { k , 1 } - t _ k ) \right ) ^ 2 \right )$$

முறங்கா-ா-af - மட்கு, - கு-கா-ம)| இறகு, - )-கா-மு) \$

$$= \sum _ { k = 0 } ^ { n - 1 } t _ { k + 1 } - t _ 0 ^ 2 \text { E } \left [ \left ( \frac { ( B _ { k + 1 } - B _ k ) ^ 2 } { k _ { k + 1 } - h _ k } \right ) ^ 2 \right ] .$$

But for every  $k$  the r.v.  $\frac { B _ { i , 1 } - B _ k } { \sqrt { t _ { k , 2 } - t _ k } }$  is  $N ( 0 , 1 )$ -distributed and the quantities

are finite and do not depend on  $k ( c = 2$ , if you really want to compute it...). Therefore, as  $| \pi | \rightarrow 0 ^ +$ ,  $\mathbb { E } \left [ ( V _ { s , t } ^ 2 ( B , \pi ) - ( t - s ) ) ^ 2 \right ] = c \sum _ { k = 0 } ^ { n - 1 } ( t _ { k + 1 } - t _ k ) ^ 2 \leq c | \pi | ^ { n - 1 } | t _ { k + 1 } - t _ k | = c | \pi | ( t - s ) \rightarrow 0 ,$  which yields the thesis.  
2) Observe that

As the paths are a.s. continuous,  $\max _ { 0 \leq i \leq m - 1 } | B _ { t _ { i + 1 } } - B _ { t _ i } | \rightarrow 0$  as  $| \pi | \rightarrow 0 ^ +$  and therefore if the paths had finite variation on  $[ s , t ]$  for  $\omega$  in some event  $A$  of positive probability, then on  $A$  we would have

## \_\_\_n\_i+\$

and therefore, taking the limit, we would have  $\lim _ { | \pi | \rightarrow 0 ^ + } V _ { s , t } ^ 2 ( B , \pi ) ( \omega ) = 0$  on  $A$ , in contradiction with point 1).

## Exercise 2.

Consider a Brownian motion  $B$  on a filtered probability space  $\left ( \Omega , \mathcal { F } , P , ( \mathcal { F } _ { t > 0 } \right )$ . Show that 1) for every  $0 \leqslant s < t$  the r.v.  $B _ { t } - B _ { s }$  is independent of  $B _ { u } , \, \forall u \leqslant s ;$ 

2) B is a Gaussian process.

Hint. To show that a stochastic processes  $\{ X _ { t } \} _ { t \in [ 0 , \infty ) }$  is Gaussian it is enough to show that for any  $t _ 1 , t _ 2 , . . . , t _ m \in$   $\mathbb { R } ^ { + }$  and any  $\alpha _ { 1 } , \alpha _ { 2 } , . . . , \alpha _ { m } \in \mathbb { R }$  the random variable  $Z = \sum _ { i = 1 } ^ { m } \alpha _ { i } X _ { t _ { i } }$  is Gaussian.

## Solution

1) From the definition of Brownian motion we know that  $B _ { u }$  is  $\mathcal { F } _ { u }$  measurable, hence  $\mathcal { F } _ { s }$  measurable since  $F _ u \subset F _ s$ . This implies that  $\sigma ( B _ u ) \subset \mathcal { F } _ s$ . Again, by definition of Brownian motion  $B _ t - B _ s$  is independent of  $\mathcal { F } _ s$ , hence it is also independent of  $\sigma ( B _ u )$  , for all  $u \leqslant s$ , which is equivalent to say that  $B _ { t } - B _ { s }$  is independent of  $B _ { u }$  for all  $u \leqslant s .$   
2) One has to prove that the joint distribution of  $B _ { t _ 1 } , . . . , B _ { t _ m }$  is Gaussian. The proof follows by induction. This is obvious if  $m = 1 :$  with  $s = 0$  one has  $B _ t \sim N ( 0 , t )$  from the definition of Brownian motion. Let us assume that  $\sum _ { i = 1 } ^ m \alpha _ i B _ { s _ i }$ , for any  $\alpha _ 1 , . . . , \alpha _ m \in \mathbb { R }$  and any  $s _ 1 , s _ 2 , \cdots , s _ m \in \mathbb { R } ^ +$ , is Gaussian and consider  $Y = \sum _ { i = 1 } ^ { m + 1 } \alpha _ i B _ { t _ i }$  with w.l.o.g.  $0 \leqslant t _ 1 < t _ 2 < \cdots < t _ { m + 1 }$ . Then, we can write  $Y = \alpha _ 1 B _ { t _ 1 } + \cdots + \alpha _ { m + 1 } B _ { t _ { m + 1 } } = \underline { [ \alpha _ 1 B _ { t _ 1 } + \cdots + ( \alpha _ { m + 1 } ) B _ { t _ m } ] } + \alpha _ { m + 1 } ( B _ { t _ { m + 1 } } - B _ { t _ m } )$ 

By the induction assumption  $\tilde { Y }$  is Gaussian and  $B _ { t _ { m + 1 } } - B _ { t _ { m } }$  is Gaussian by definition and independent of \tilde{Y}\$ via point 1). This yields the thesis.

## Exercise 3.

The family of Haar functions  $\{ h _ k \} _ { k \geq 0 }$  is defined for  $0 \leqslant t \leqslant 1$  as

$$h _ 0 ( t ) = 1 , \quad h _ 1 ( t ) = \left \{ \frac { 1 } { - 1 } - \frac { i f ( 0 < t < 1 ) } { i f - 1 / 2 < t < 1 } \right \}$$

and for  $2 ^ { n } \leqslant k < 2 ^ { n + 1 }$  with  $n = 1 , 2 , . . .$  as

A - Col otherwis -

The system of Haar functions  $\{ h _ k \} _ { k \geq 0 }$  is orthonormal and complete in  $\mathrm { L } ^ 2 ( 0 , 1 )$ . From the Haar functions one can define the family of Schauder functions  $\{ s _ k \} _ { k \geq 0 }$  as  $s _ k ( t ) = \langle \chi _ { [ 0 , t ] } , h _ k \rangle$  for  $0 \leqslant t \leqslant 1$ , where  $\{ h _ k \} _ { k \geq 0 }$  are the Haar functions and  $\langle \cdot , \cdot \rangle$  is the inner product in  $\mathrm { L } ^ { 2 } ( 0 , 1 ) .$ 

Consider the stochastic process

$$W ( t ) = \sum _ { k = 0 } ^ \infty \xi _ k s _ k ( t ) , \quad W ( t ) . \quad ( 3 . 1 )$$

where  $\{ \xi _ k \} _ { k \geq 0 }$  is a sequence of independent standard Gaussian random variables  $\xi _ k \sim N ( 0 , 1 )$ .

1) Show that  $E [ W ( t ) W ( s ) ] = \min \{ r , t \}$  for all  $0 \leqslant r , t \leqslant 1$ .

2) Show that W(t) is actually a Brownian motion. Equation (3.1) is the Lévy-Ciesielski construction of the Brownian motion.

## Solution

1) For  $0 \leqslant s , t \leqslant 1 ,$  considering the properties of Haar functions we have

$$E [ W ( t ) W ( s ) ] = \sum _ { k = 0 } ^ { \infty } \sum _ { k = 0 } ^ { \infty } s _ k ( t ) s _ k ( s ) E [ \xi _ k \xi _ k ] = \sum _ { k = 0 } ^ { \infty } s _ k ( t ) s _ k ( s )
= \sum _ { k = 0 } ^ { \infty } \langle \chi _ { ( 0 , t ) } , h _ k \rangle \langle \chi _ { ( 0 , s ) } , h _ k \rangle = \langle \chi _ { ( 0 , s ) } , \sum _ { k = 0 } ^ { \infty } \langle \chi _ { ( 0 , s ) } , h _ k \rangle h _ k \rangle = \langle \chi _ { ( 0 , t ) } , \chi _ { ( 0 , s ) } \rangle$$

$$= \min \{ s , t \} .$$

2) To prove that  $W ( \cdot )$  is a Brownian motion, we first note that clearly  $W ( 0 ) = 0$  a.s. We assert as well that  $W ( t ) - W ( s )$  is  $N ( 0 , t - s )$  for all  $0 \leqslant s \leqslant t \leqslant 1$ . To prove this, let us compute

$$E \left ( e ^ { i \lambda ( W ( t ) - W ( s ) ) } \right ) = E \left ( e ^ { i \lambda \sum _ { k = 0 } ^ { \infty } \xi _ k ( s _ k ( t ) - s _ k ( s ) ) } \right )$$

= II (e (10-10) by independence

 $= \prod _ { k = 1 } ^ { \infty } e ^ { - \frac { \Delta _ k ^ 2 } { 2 } ( s _ k ( s ) - s _ k ( s ) ) ^ 2 } \quad \sinh \cosh k ( 0 , 1 )$   $= e ^ { - \frac { 2 ^ 2 } { 2 } } \sum _ { k = 0 } ^ { \infty } ( s _ k ( t ) - s _ k ( s ) ) ^ 2$  -  $( 3 . 2 )$   $= e ^ { - \frac { \lambda ^ 2 } { 2 } } \sum _ { k = 0 } ^ { \infty } s _ k ^ { 2 } ( t ) - 2 s _ k ( t ) s _ k ( s ) + s _ k ^ 2 ( s )$   $= e ^ { - \frac { \Delta ^ 2 } { 2 } ( t - 2 s + s ) } \quad \text { b y f i r s t }$   $= e ^ { - \frac { \lambda ^ 2 } { 2 } } ( t - s )$ 

By uniqueness of characteristic functions, the increment  $W ( t ) - W ( s )$  is  $N ( 0 , t - s ) ,$  as asserted. Next we claim for all  $m = 1 , 2 , . . .$  and for all  $0 = t _ 0 < t _ 1 < \cdots < t _ m \leqslant 1$  , that

Once this is proved, we will know from uniqueness of characteristic functions that

$$F _ { W ( t _ 1 ) - W ( t _ 0 ) , \dots , W ( t _ m ) - W ( t _ { m - 1 } ) } ( x _ 1 , \dots , x _ m ) = F _ { W ( t _ 1 ) - W ( t _ 0 ) } ( x _ 1 ) \cdots F _ { W ( t _ m ) - W ( t _ m ) - W ( t _ { m - 1 } ) } ( x _ m )$$

for all  $x _ 1 , . . . x _ m \in \mathbb { R }$ . This proves that

$$W ( t _ 1 ) - W ( t _ 0 ) , . . . , W ( t _ m ) - W ( t _ { m - 1 } ) \quad \text { a r e i n d e p e n d e n t . }$$

## Thus (3.3) will establish the thesis. Now in the case m = 2, we have

$$E ( e ^ { i [ \lambda _ 1 ( W ( t _ 1 ) - W ( t _ 0 ) ) + \lambda _ 2 ( W ( t _ 2 ) - W ( t _ 1 ) ) ] } ) = E ( e ^ { i [ ( \lambda _ 1 - \lambda _ 2 ) W ( t _ 1 ) + \lambda _ 2 W ( t _ 2 ) ] } ) \quad \mathrm { u s i n g } W ( t _ 0 ) = 0 \text { a . s }
E \left ( e ^ { i ( \lambda _ 1 - \lambda _ 2 ) } \sum _ { k = 0 } ^ { \infty } \xi _ { k } s _ { k } ( t _ 1 ) + i \lambda _ 2 \sum _ { k = 0 } ^ { \infty } \xi _ { k } S _ k ( t _ 2 ) \right )$$

$$\prod _ { i = 1 } ^ m E ( e ^ { i \xi _ k [ ( \lambda _ 1 - \lambda _ 2 ) s _ k ( t _ 1 ) + \lambda _ 2 s _ k ( t _ 2 ) ] } )$$

$$= e ^ { - \frac { 1 } { 2 } \left [ ( \lambda _ 1 - \lambda _ 2 ) ^ 2 t _ 1 + 2 ( \lambda _ 1 - \lambda _ 2 ) \lambda _ 2 t _ 1 + \lambda _ 2 ^ 2 t _ 2 \right ] } \quad ( \sin c e \sum _ k s _ k ( t ) s _ k ( s ) = \operatorname* { m i n } \{ s , t \} , \text { s e e p o i n t } 1 . )
= e ^ { - \frac { 1 } { 2 } } \left [ \lambda _ 1 ^ 2 t _ 1 + \lambda _ 2 ^ 2 ( t _ 2 - t _ 1 ) \right ]$$

(3.4)

This is (3.3) for m = 2, and the general case follows similarly.

## Exercise 4.

The family of Schauder functions  $\{ s _ k \} _ { k \geq 0 }$  is defined for  $0 \leqslant t \leqslant 1$  as  $s _ { k } ( t ) = \langle \chi _ { [ 0 , t ] } , h _ { k } \rangle$  , where  $\{ h _ { k } \} _ { k \geq 0 }$  are the Haar functions and  $\langle \cdot , \cdot \rangle$  is the inner product in  $\mathrm { L } ^ 2 ( 0 , 1 )$ . Let  $W ( t ) = \sum _ { k = 0 } ^ { \infty } \xi _ { k } s _ { k } ( t )$  be the Lévy-Ciesielski expansion of a Brownian motion, where {\xi k}}\_k20 is a sequence of independent standard Gaussian random variables  $\xi _ k \sim N ( 0 , 1 )$ .

 $i ) \,$  Show that there exists a constant  $C > 0$  such that for all  $k \geqslant 2$  it holds

$$P ( | \xi _ k | > 4 \sqrt { \log k } ) \leqslant C k ^ { - 4 } ,$$

and deduce that almost surely there exists a positive integer  $\bar { k }$  such that for all  $k > \bar { k }$  it holds  $| \xi _ { k } | \leqslant 4 \sqrt { \log k } .$ 

Hint. Apply Borel–Cantelli lemma.

$$i i )$ Prove that the series $W ( t )$ converges uniformly for $t \in [ 0 , 1 ] .$$

Hint. You can follow these steps where C > 0 is a positive constant.

a) Show that almost surely for  $n$  big enough  $\max _ { 2 ^ n \leq k < 2 ^ { n + 1 } } | \xi _ k | \leqslant C 2 ^ { \frac { 1 } { 4 } }$ .  
b) Show that  $\sum _ { k = 2 n } ^ { 2 n + 1 } | s _ k ( t ) | \leq 2 ^ { - \frac { n - 2 } { 2 } }$ .  
c) Show that for  $m$  big enough  $\sum _ { k = 2 m } ^ { \infty } | \xi _ k | | s _ k ( t ) | \leq C \sum _ { n = m } ^ { \infty } 2 ^ { - \frac { n - 1 } { 4 } }$ .

## Solution

i) For any  $x > 0$  and  $k \geqslant 2$  we have

$$P ( k _ k | > x ) = \frac { 2 } { \sqrt { 2 \pi } } \int _ 0 ^ { \infty } e ^ { - \frac { 2 \pi } { 2 } } < \frac { 2 } { \sqrt { 2 \pi } } e ^ { - \frac { 2 } { 2 } } \int _ 0 ^ { \infty } e ^ { - \frac { 2 } { 2 } } < \frac { 2 } { \sqrt { 2 \pi } } e ^ { - \frac { 2 } { 2 } } \int _ 0 ^ { \infty } e ^ { - \frac { 2 } { 2 } } e ^ { - \frac { 2 } { 2 } } e ^ { - \frac { 2 } { 2 } .$$

Hence, setting  $x = 4 \sqrt { \log k }$  and  $C = \frac { 2 } { \sqrt { 2 \pi } } \int _ 0 ^ { \infty } e ^ { - \frac { \pi } { 4 } }$  , we obtain

$$P ( | \xi _ k | > 4 \sqrt { \log k } ) \leqslant C e ^ { - 4 \log k } \leqslant C k ^ { - 4 } .$$

Since  $\sum k ^ { - 4 } < \infty$ , Borel-Cantelli lemma implies that  $P ( | \xi _ k | > 4 \sqrt { \log k }$  i.o.) = 0. Consequently,  $P ( | \xi _ { k } | \leqslant 4 \sqrt { \log k }$  eventually)  $= 1$  and almost surely for any sufficiently large  $k$  it holds  $| \xi _ { k } | \leqslant 4 \sqrt { \log k } .$  ii) First, note that  $\sqrt { \log k } \leqslant \sqrt { 2 } k ^ { 1 / 4 }$  (for all  $x , \alpha > 0$  we have  $\alpha \log x = \log ( x ^ \alpha ) \leqslant x ^ \alpha )$ , hence from the previous point we have

where  $C = 4 \sqrt { 2 }$ . Furthermore, note that for any  $2 ^ n \leq k < 2 ^ { n + 1 }$  with  $n \geqslant 2$  and for all  $0 \leqslant t \leqslant 1$ ,  $| s _ k ( t ) | \leqslant 2 ^ { - ( n + 2 ) / 2 }$  (hat functions) and therefore

$$\sum _ { k = 2 } ^ { 2 - 1 } | s _ k ( t ) | < 2 ^ { - \frac { 1 } { 2 } } ,$$

as the hat functions have non-overlapping supports. Consequently, for any  $0 \leqslant t \leqslant 1$  , we bound the remainder by

$$\sum _ { i = 1 } ^ { \infty } \xi _ { k l } | v _ { k l } ( t ) | = \sum _ { n = 0 } ^ { \infty } \sum _ { k = 0 } ^ { n - 1 } | \xi _ { k l } | s _ { k l } ( t ) | \leq C \sum _ { n = 0 } ^ { \infty } 2 ^ { - \frac { 1 } { 2 } } z ^ { - \frac { 1 } { 2 } } \leq C \sum _ { n = 0 } ^ { \infty } 2 ^ { - \frac { 1 } { 2 } } .$$

Since the geometric series  $\sum ( 2 ^ { - 1 / 4 } ) ^ n$  converges, the remainder is smaller than  $\epsilon$  for sufficiently large  $m$ . As this holds for all  $0 \leqslant t \leqslant 1 ,$  the series converges uniformly on  $[ 0 , 1 ] .$ 

## Exercise 5.

(Brownian bridge) Let T > 0 and consider the interval (0, T]. A Brownian bridge is a standard Gaussian process  $( Z ( t ) , 0 \leqslant t \leqslant T )$  such that

$$\text { C o v } ( Z ( t ) , Z ( s ) ) = \text { m i n } \{ s , t \} - \frac { s t } { T } .$$

Let  $( B ( t ) , 0 \leqslant t \leqslant T )$  be a standard Brownian motion.

 $i$ ) Show that  $Z ( t ) = B ( t ) - \frac { t } { n } B ( T )$  is a Brownian bridge.

In some applications it is useful to construct a modified Wiener process  $( X ( t ) , 0 \leqslant t \leqslant T )$  for which all sample paths satisfy  $X ( 0 ) = x$  and  $X ( T ) = y$  for some  $x , y \in \mathbb { R }$ .

ii) Using the Brownian bridge, construct such a Gaussian process with

$$\mathbb { E } [ X ( t ) ] = x - \frac { t } { T } ( x - y ) \quad \text { a n d } \quad \text { C o v } ( X ( t ) , X ( s ) ) = \min \{ s , t \} - \frac { s t } { T } .$$

 $i i i ) \,$  Simulate the stochastic process  $( X ( t ) , 0 \leqslant t \leqslant 2 )$  constructed in point  $i i )$  with  $X ( 0 ) = 1$  and  $X ( 2 ) = 2 .$  Use different step sizes  $\Delta t = 2 ^ { - 4 } , 2 ^ { - 6 } , 2 ^ { - 8 }$  and approximate  $\mathbb { E } [ X ( t ) ]$  over  $M = 2 0 , 2 0 0 , 2 0 0 0$  trajectories.

## Solution

 $i )$  It is clear that  $Z$  is a standard Gaussian process. Furthermore, for any  $0 \leqslant s , t \leqslant T$  we have  $\mathbb { E } ( Z ( t ) Z ( s ) ) = \mathbb { E } ( B ( t ) B ( s ) ) - \frac { t } { T } \mathbb { E } ( B ( T ) B ( s ) ) - \frac { s } { T } \mathbb { E } ( B ( T ) B ( t ) ) + \frac { s t } { T ^ 2 } \mathbb { E } ( B ( T ) ^ 2 )$   $= \min \{ s , t \} - \frac { s t } { T } .$ 

ii) The desired Brownian bridge is given by  $X ( t ) = x + B ( t ) - \frac { t } { \pi } ( x + B ( T ) - y )$ . As  $B ( t ) \sim N ( 0 , t )$ , it is clear that  $\mathbb { E } ( X ( t ) ) = x - \frac { t } { r } ( x - y )$ . By definition of covariance and applying the properties of Brownian motion, we have  $\operatorname { C o v } ( X ( t ) , X ( s ) ) = \mathbb { E } \left ( ( X ( t ) - \mathbb { E } ( X ( t ) ) ) ( X ( s ) - \mathbb { E } ( X ( s ) ) ) \right )$  =  $\mathbb { E } \left ( \left ( B ( t ) - \frac { t } { T } B ( T ) \right ) ( B ( s ) - \frac { s } { T } B ( T ) ) \right ) = \text { m i n i n }$  in  $\{ s , t \} - \frac { s t } { T } .$  ု.

ii) The plots are given in Figure 1.

| 4 | Δt = 0.0625, 20 sample paths    | Δt = 0.0625, 200 sample paths |   |                                           | = 0.0625, 2000 sample paths              |
|---|---------------------------------|-------------------------------|---|-------------------------------------------|------------------------------------------|
| 0 |                                 | 0                             |   |                                           |                                          |
|   | 0 0.5 1 1.5 2                   |                               |   | 0 0.5 1 1.5 2                             | 0 0.5 1 1.5                              |
| t |                                 |                               |   |                                           |                                          |
|   | Δt = 0.015625, 20 sample paths  |                               |   | Δt = 0.015625, 200 sample paths           | \Delta t = 0.015625, 2000 sample paths 4 |
|   |                                 | 0                             |   |                                           |                                          |
| 0 | 0.5 1 1.5 2                     |                               |   | 0 0.5 1 1.5 2                             | 0 0.5 1 1.5                              |
|   |                                 |                               | t |                                           | t                                        |
|   | At = 0.0039062, 20 sample paths |                               |   | \Delta t = 0.0039062, 200 sample paths 41 | µt = 0.0039063, 2000 sample paths        |

Figure 1: Brownian bridge. The red and green lines are the empirical and exact averages, respectively.

## Exercise 6.

In some circumstances, we compute a discretized Brownian path  $\{ t _ i , W _ i \} _ { i = 0 } ^ L$  with  $\Delta = t _ { i + 1 } - t _ i$  and then wish to refine the discretization; that is, to compute values for the path at one or more times in between the set  $\{ t _ i \} _ { i = 0 } ^ { L }$ . To be specific, suppose we need a new value  $W _ { i + 1 }$ , to represent the path at time  $t _ { i + 1 } : = \frac { 1 } { 2 } ( t _ i + t _ { i + 1 } )$ .

To be consistent, the new r.v.  $W \left ( t _ { i + \frac { 1 } { 2 } } \right )$  has to satisfy all the properties of Brownian motion.

## 1) Show that

 $W \left ( t _ { t + \frac { 1 } { 2 } } \right ) = \frac { 1 } { 2 } ( W ( t _ i ) + W ( t _ { t + 1 } ) ) + Y _ { t + \frac { 1 } { 2 } } , \quad \text { w h e r e } Y _ { i + \frac { 1 } { 2 } } \sim N \left ( 0 , \frac { 1 } { 4 } \Delta t \right )$  with  $Y _ { i + 1 }$  independent of all other r.v. used to create the path, guarantees all the properties of a Brownian motion.  
2) Generalize the formula (6.1) to the case where, given  $W ( t _ { i } )$  and  $W ( t _ { i + 1 } )$ , a value is needed for  $W ( t _ i + \alpha A t )$  for some  $\alpha \in ( 0 , 1 )$ .  
3) Simulate a Brownian motion Wt, where  $t \in [ 0 , 4 ]$  for a mesh of  $N = 1 0 1$  points, hence  $h = 4 \cdot 1 0 ^ { - 2 }$ . Refine  $W$  with 201 points for  $\alpha = \frac { 1 } { 4 } , \frac { 1 } { 2 }$  using the formula point 2) and for each value of  $\alpha$  plot  $W$  and its refinement.

## Solution

1) An obvious first try is to take the average of the neighboring values; so  $W \left ( t _ { i + 2 } \right ) = \frac { 1 } { 2 } ( W ( t _ { i } ) + W ( t _ { i + 1 } ) )$ .

This leads to  $W ( t _ { i + 1 } ) - W \left ( t _ { i + \frac { 1 } { 2 } } \right ) = \frac { 1 } { 2 } ( W ( t _ { i + 1 } ) - W ( t _ i ) ) \sim \frac { 1 } { 2 } N ( 0 , \Delta t ) \sim N \left ( 0 , \frac { 1 } { 4 } \Delta t \right )$  and similarly,  $W \left ( t _ { i + 2 } \right ) - W ( t _ i ) \sim N \left ( 0 , \frac { 1 } { 4 } \Delta t \right )$ , whereas in order to preserve second property on the refined mesh we require these increments to be  $N \left ( 0 , \frac { 1 } { 2 } \Delta t \right )$ . The normal distribution is preserved under addition, and that variances add. This suggests taking  $W \left ( t _ { i + \frac { 1 } { 2 } } \right ) = \frac { 1 } { 2 } ( W ( t _ i ) + W ( t _ { i + 1 } ) ) + Y _ { i + \frac { 1 } { 2 } } , \quad \text { w h e r e } Y _ { i + \frac { 1 } { 2 } } \sim N \left ( 0 , \frac { 1 } { 4 } \Delta t \right )$  with  $Y _ { i + 1 }$  independent of all other random variables used to create the path. This gives  $W ( t _ { i + 1 } ) - W \left ( t _ { i + 2 } \right ) \sim N \left ( 0 , \frac { 1 } { 2 } \Delta t \right ) \quad \text { a n d } \quad W \left ( t _ { i + \frac { 1 } { 2 } } \right ) - W ( t _ i ) \sim N \left ( 0 , \frac { 1 } { 2 } \Delta t \right )$  as required for the second properties. To respect the independence of Brownian increments, we must ensure that the new increments  $W ( t _ { i + 1 } ) - W \left ( t _ { i + 1 } \right )$  and  $W \left ( t _ { i + \frac { 1 } { 2 } } \right ) - W ( t _ i )$  are independent. Since both are normally distributed, this reduces to showing that the expected value of their product is the product of their expected values. Now,  $\mathbb { E } \left [ \left ( W ( t _ { i + 1 } ) - W \left ( t _ { i + \frac { 1 } { 2 } } \right ) \right ) \left ( W \left ( t _ { i + \frac { 1 } { 2 } } \right ) - W ( t _ i ) \right ) \right ]$  has the form  $\mathbb { E } \left [ \left ( \frac { W ( t _ { t + 1 } ) - W ( t _ i ) } { 2 } - Y _ { t + \frac { 1 } { 2 } } \right ) \left ( \frac { W ( t _ { t + 1 } ) - W ( t _ { t + 1 } ) } { 2 } + Y _ { t + 2 } \right ) \right ]$ 

## This simplifies to

$$\mathbb { E } \left [ \left ( \frac { W ( t _ { s , 1 } ) - W ( t _ { s , 1 } ) } { 2 } \right ) ^ 2 - Y _ { s , 2 } ^ 2 \right ) = \mathbb { E } \left [ \left ( \frac { W ( t _ { s , 1 } ) - W ( t _ { s , 1 } ) } { 2 } \right ) ^ 2 \right ] - \mathbb { E } \left [ Y _ { e ^ 2 } ^ 2 \right ]$$

$$= \frac { \Delta t } { 4 } - \frac { \Delta t } { 4 }$$

as required. It follows that this construction generates a W(t\_i1 ] that preserves the three defining properties of Brownian motion.

## Computationally, this implies that setting

 $W _ { i + \frac { 1 } { 2 } } = \frac { 1 } { 2 } ( W _ i + W _ { i + 1 } ) + \frac { 1 } { 2 } \sqrt { \Delta t } \xi _ i , \quad \text { w h e r e } \xi _ i$  is an independent  $N ( 0 , 1 )$  sample, allows us to ”fill in” a discretized Brownian path from resolution  $\Delta t$  to resolution  $\frac { 1 } { 2 } \Delta t$ .

## 2) We start by putting

$$W ( t _ i + \alpha \Delta t ) = ( 1 - \alpha ) W ( t _ i ) + \alpha W ( t _ { i + 1 } )$$

and we compute  $W ( t _ { i + 1 } ) - W ( t _ i + \alpha \Delta t )$ . We have  $W ( t _ i + \alpha \Delta t ) = ( 1 - \alpha ) W ( t _ i ) + \alpha W ( t _ { i + 1 } ) + ( 1 - \alpha ) W ( t _ { i + 1 } ) - ( 1 - \alpha ) W ( t _ { i + 1 } )$   $= ( 1 - \alpha ) ( W ( t _ i ) - W ( t _ { i + 1 } ) ) + W ( t _ { i + 1 } )$ 

Then

$$W ( t _ { i + 1 } ) - W ( t _ i + \alpha \Delta t ) = ( 1 - \alpha ) ( W ( t _ { i + 1 } ) - W ( t _ i ) ) \sim N ( 0 , ( 1 - \alpha ) ^ 2 \Delta t )$$

Since, by hypothesis of the Brownian motion  $W ( t _ { i + 1 } ) - W ( t _ i + \alpha A t )$  has to be normally distributed with variance  $( 1 - \alpha ) \Delta t$  , we have to find a normal random variable  $Y _ { i + a } \sim N ( 0 , k ( \alpha ) \Delta t )$  such that  $( 1 - \alpha ) ^ 2 + k ( \alpha ) = 1 - \alpha$  that is,  $k ( \alpha ) = \alpha - \alpha ^ 2$ . Then, we put  $W ( t _ i + \alpha \Delta t ) = ( 1 - \alpha ) W ( t _ i ) + \alpha W ( t _ { i + 1 } ) + Y _ { i + a }$ 

where  $Y _ { i + a }$  is an independent random variable normally distributed with zero mean and variance  $\alpha - \alpha ^ { 2 } .$  We have to verify the assumptions of the Brownian motion for  $W ( t _ { i } + \alpha A t )$  as in (10).

We have  $W ( t _ i + 1 ) - W ( t _ i + \alpha \Delta t ) = ( 1 - \alpha ) ( W ( t _ { i + 1 } ) - W ( t _ i ) ) - Y _ { i + \alpha }$  that is, W (ti + 1) - W (ti + at)~ N (0, (1 - a) At) and  $W ( t _ i + \alpha \Delta t ) - W ( t _ i ) = \alpha ( W ( t _ { i + 1 } ) - W ( t _ i ) ) + Y _ { i + a }$  that is, W(t{i+\alpha\Delta t)-W(t{i})\sim N(0,\alpha\Delta t)

It remains to show that  $W ( t _ { i + 1 } ) - W ( t _ i + \alpha \Delta t )$  and  $W ( t _ i + \alpha \Delta t ) - W ( t _ i )$  are independent with  $W ( t _ { i } + \alpha \Delta t )$  as in (10). We have that

 $\mathbb { E } [ ( W ( t _ { i + 1 } ) - W ( t _ { i + \alpha } ) ( W ( t _ i + \alpha ) - W ( t _ i ) ) ]$  assumes the form  $\mathbb { E } [ ( ( 1 - \alpha ) ( W ( t _ { i + 1 } ) - W ( t _ { i } ) ) - Y _ { i + a } ) ( \alpha ( W ( t _ { i + 1 } ) - W ( t _ { i } ) ) + Y _ { i + a } ) ]$ 

Due to the independence of  $Y _ { i + a }$  , the above expression simplifies to

$$\mathbb { E } [ ( 1 - \alpha ) \alpha ( W ( t _ { i + 1 } ) - W ( t _ i ) ) ^ 2 - ( Y _ { i + \alpha } ) ^ 2 ] = ( 1 - \alpha ) \alpha \mathbb { E } [ ( W ( t _ { i + 1 } ) - W ( t _ i ) ) ^ 2 ]
= ( 1 - \alpha ) \alpha \Delta t - ( \alpha - \alpha ^ 2 ) \Delta t = 0$$

Therefore the two random variables are independent as required from the properties of Brownian motion.

Δt = 0.04, alpha=0.25 Δt = 0.04, alpha=0.5

3) 2 3 4 0 1 Δt = 0.04, alpha=0.75 2 3

Figure 2: Brownian motion and its refinement for  $\alpha = 0 . 2 5 , 0 . 5 , 0 . 7 5 .$