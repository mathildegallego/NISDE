## Series 3 - September 23, 2026

## Exercise 1.

Consider two independent Brownian motions  $B , W$  on a filtered probability space  $\left ( \Omega , \mathcal { F } , P , ( \mathcal { F } _ { t } ) _ { t > 0 } \right )$  with the usual condition.

1) Show that  $B _ { t } ^ { 2 } - t$  is a martingale.  
2) Show that  $B _ t W _ t$  is a martingale.  
3) Show that  $B _ t ^ 4 - 6 t B _ t ^ 2 + 3 t ^ 2$  is a martingale.

## Solution

1) As  $t$  is deterministic,  $B _ { t } ^ { 2 } - t$  is for sure adapted. Moreover,  $\mathbb { E } [ | B _ { t } ^ { 2 } - t | ] \leqslant 2 t$  for all  $t ,$  then  $B _ { t } ^ { 2 } - t$  is integrable for all t. Let us check the martingale property: one has

 $\mathbb { E } [ B _ t ^ 2 - t | \mathcal { F } _ s ] = \mathbb { E } [ B _ t ^ 2 | \mathcal { F } _ s ] - t .$  But, it holds  $\mathbb { E } [ B _ t ^ 2 | \mathcal { F } _ s ] = \underline { B } [ ( B _ t - B _ s + B _ s ) ] = \mathbb { E } [ ( B _ t - B _ s ) _ 2 ^ 2 | \mathcal { F } _ s ] + E [ B _ s ) B _ s | \mathcal { F } _ s ] + E [ 2 ( B _ t - B _ s ) B _ s | \mathcal { F } _ s ] \quad ( 1 . 2 )$  It follows that  $\mathbb { E } [ B _ t ^ 2 - t | \mathcal { F } _ s ] = ( t - s ) + B _ s ^ 2 - t = B _ s ^ 2 - s .$ 

2) We have that BW is adapted since so are B and W as the product of R-valued functions is measurable. Moreover, the product BW is integrable. Indeed, one has

$$\mathbb { E } [ | B _ t W _ t | ] = E [ | B _ t | ] E [ | W _ t | ] < \infty ,$$

for  $t \geqslant 0 ,$  as  $B$  and  $W$  are independent and integrable. To conclude that  $B W$  is a martingale, we only need to check the martingale property:

 $\mathbb { E } [ B _ t W _ t | \mathcal { F } _ s ] = \mathbb { E } [ ( B _ t - B _ s + B _ s ) ( W _ t - W _ s + W _ s ) | \mathcal { F } _ s ] = \mathbb { E } [ ( B _ t - B _ s ) ( W _ t - W _ s ) ] + B _ s W _ s , \quad \text { f o r } t \geqslant s \geq 0 ,$  (1.3) where the last equality follows from the independence of the increments of W and B. -  
3) Let  $M _ t = B _ t ^ 4 - 6 t B _ t ^ 2 + 3 t ^ 2$  . Since  $B$  is adapted,  $M$  is adapted. Moreover, using

EB1. E B = 32 (1.4) we obtain  $\mathbb { E } [ | M _ t | ] \leq \mathbb { E } [ B _ t ^ 4 ] + 6 t \mathbb { E } [ B _ t ^ 2 ] + 3 t ^ 2 = 1 2 t ^ 2 < \infty .$  - (1.5) n Thus  $M _ t$  is integrable. Let  $t \geqslant s \geqslant 0$  and write  $B _ t = B _ s + ( B _ t - B _ s )$ . Set  $X = B _ t - B _ s$ . Then  $X$  is independent of  $\mathcal { F } _ s$  and  $X \sim \mathcal { N } ( 0 , t - s )$ . In particular,  $\mathbb { E } [ X ] = 0 , \quad \mathbb { E } [ X ^ 2 ] = t - s , \quad \mathbb { E } [ X ^ 3 ] = 0 , \quad \mathbb { E } [ X ^ 4 ] = 3 ( t - s ) ^ 2 .$ 

## Expanding $( B _ { s } + X ) ^ { 4 }$ , we get

$$\mathbb { E } [ B _ t ^ 4 | \mathcal { F } _ s ] = \mathbb { E } [ ( B _ s + X ) ^ 4 | \mathcal { F } _ s ]
= B _ 6 ^ 4 + 4 B _ 5 ^ 3 \mathbb { E } [ X ] + 6 B _ s ^ 2 \mathbb { E } [ X ^ 2 ] + 4 B _ s \mathbb { E } [ X ^ 3 ] + \mathbb { E } [ X ^ 4 ]
= B _ s ^ 4 + 6 B _ s ^ 2 ( t - s ) + 3 ( t - s ) ^ 2 .$$

Similarly,  $\mathbb { E } [ B _ t ^ 2 \mid \mathcal { F } _ s ] = B _ s ^ 2 + ( t - s )$ . Consequently,  $\mathbb { E } [ M _ t \mid \mathcal { F } _ s ] = \mathbb { E } [ B _ t ^ 4 \mid \mathcal { F } _ s ] - 6 t \mathbb { E } [ B _ t ^ 2 \mid \mathcal { F } _ s ] + 3 t ^ 2$   $= B _ 5 ^ 4 + 6 B _ s ^ 2 ( t - s ) + 3 ( t - s ) ^ 2 - 6 t ( B _ s ^ 2 + t - s ) + 3 t ^ 2$   $= B _ s ^ 4 - 6 s B _ s ^ 2 + ( 3 ( t - s ) ^ 2 - 6 t ( t - s ) + 3 t ^ 2 ) .$ 

Finally,  $3 ( t - s ) ^ { 2 } - 6 t ( t - s ) + 3 t ^ { 2 } = 3 s ^ { 2 } ,$  and hence  $\mathbb { E } [ M _ { t } \mid \mathcal { F } _ { s } ] = B _ { s } ^ { 4 } - 6 s B _ { s } ^ { 2 } + 3 s ^ { 2 } = M _ { s } .$  Therefore,  $B _ { t } ^ { 4 } - 6 t B _ { t } ^ { 2 } + 3 t ^ { 2 }$  is a martingale.

## Exercise 2.

Let  $\{ W ( t ) \} _ { t \geq 0 }$  be a Brownian motion with respect to a filtration  $\{ \mathcal { F } _ { t } \} _ { t \geq 0 }$ . Consider the quantity  $I ( P , \lambda ) = \sum _ { j = 1 } ^ m W ( t _ j ^ k ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) ,$  where  $P = \{ 0 = t _ 0 < t _ 1 < . . . < t _ m = t \}$  is a partition of  $[ 0 , t ]$  of size  $\Delta = \frac { t } { m } ,$  i.e.,  $t _ j = j \Delta$  for  $j = 0 , . . . , m$ , and  $t _ j ^ \lambda = t _ { j - 1 } + \lambda ( t _ j - t _ { j - 1 } )$  with  $\lambda \in [ 0 , 1 ]$  for  $j = 1 , . . . , m$  are intermediate points. Define the quantity  $I _ \lambda ( t ) = \frac { 1 } { 2 } W ( t ) ^ 2 + \left ( \lambda - \frac { 1 } { 2 } \right ) t .$  1) Show that  $I ( P , \lambda ) \to I _ { \lambda } ( t )$  in  $\mathrm { L } ^ { 2 }$  as  $m \rightarrow \infty$  and  $\Delta = { \frac { t } { - } } \rightarrow 0$ .

2) Show that  $I _ \lambda ( t )$  is a martingale with respect to the natural filtration if and only if  $\lambda = 0$ .

## Solution

1) One can rewrite  $I ( P , \lambda )$  as  $I ( P , \lambda ) = \sum _ { i = 1 } ^ m W ( t _ j ^ \lambda ) ( W ( t _ j ) - W ( t _ j - 1 ) )$   $= \frac { W ( t ) ^ 2 } { 2 } - \frac { 1 } { 2 } \sum _ { j = 1 } ^ m ( W ( t _ j ) - W ( t _ j + 1 ) ) ^ 2 + \sum _ { j = 1 } ^ m ( W ( t _ j ^ k ) - W ( t _ j + 1 ) ) ^ 2$   $+ \sum _ { j = 1 } ^ m ( W ( t _ j ) - W ( t _ j ^ \lambda ) ) ( W ( t _ j ^ \lambda ) - W ( t _ j ^ \lambda ) )$  We start proving that

## Indeed, one has

 $\left ( \sum _ { i = 1 } ^ m ( W ( t _ j ) - W ( t _ { j - 1 } ) ) ^ 2 - t \right ) = \sum _ { j = 1 } ^ m ( W ( t _ j ) - W ( t _ { j - 1 } ) ^ 2 - ( t _ j - t _ { j - 1 } ) ,$  and thus, writing for the sake of notation  $W ( t _ j ) - W ( t _ { j - 1 } ) = \Delta W _ j$  and  $t _ j - t _ { j - 1 } = \Delta t _ j$  , it follows that  $\mathbb { E } [ \sum _ { j = 1 } ^ { n _ k } ( W ( t _ { j - 1 } ) - W ( t _ { j - 1 } ) ^ 2 - t ) ^ 2 ] = \sum _ { k = 1 } ^ { m _ k } \sum _ { j = 1 } ^ { m _ k } \mathbb { E } [ ( \Delta W _ k ^ 2 - \Delta t _ j ) ( \Delta W _ j ^ 2 - \Delta t _ j ) ]$   $= \sum _ { j = 1 } ^ { m } \mathbb { E } [ ( \Delta W _ { j } ^ { 2 } - \Delta t _ { j } ) ^ { 2 } ] + \sum _ { k = 1 } ^ { m - 1 } \sum _ { j = 1 } ^ { m } 2 \mathbb { E } [ ( \Delta W _ { k } ^ { 2 } - \Delta t _ { k } ) ( \Delta W _ { j } ^ { 2 } - \Delta t _ { j } ) ]$ 

 $= \sum _ { j = 1 } ^ { m } ( \mathbb { E } [ Y _ j ^ { s _ i } ] - 2 \mathbb { E } [ Y _ j ^ { s _ i } ] + 1 ) ( t _ j - t _ { j - 1 } ) ^ 2$   $= \sum _ { j = 1 } ^ m ( 3 - 2 + 1 ) ( t _ j - t _ { j - 1 } ) ^ 2 = 2 t \Delta \rightarrow 0 , \text { a s } \Delta \rightarrow 0 ,$  (2.3) using that, for  $j \neq k , \, \Delta W _ { j }$  and  $\Delta W _ { k }$  are independent and  $\mathbb { E } [ ( \Delta W _ { j } ) ^ { 2 } - \Delta t _ { j } ] = 0 .$  Therefore, we have that  $\mathrm { T } _ { 1 } \rightarrow t$  and  $\mathrm { T } _ { 2 } \rightarrow \sum _ { j = 1 } ^ { m } [ \lambda ( t _ { j } - t _ { j - 1 } ) + t _ { j - 1 } ] - t _ { j - 1 } = \lambda t$  in L2 as  $\Delta \rightarrow 0$ . For  $\mathrm { T } _ { 3 }$  defining  $\Delta _ { \lambda } W _ { j } = ( W ( t _ { j } ) - W ( t _ { j } ^ { \lambda } ) ) ( W ( t _ { j } ^ { \lambda } ) - W ( t _ { j - 1 } ) )$  and using the properties of Brownian motion we have that  $\mathbb { E } [ ( T _ 0 ) ^ 2 ] = \mathbb { E } \left [ \sum _ { j = 1 } ^ m [ ( W ( t _ j ) - W ( t _ j ^ \lambda ) ) ( W ( t _ j ^ \lambda ) - W ( t _ j ^ { \lambda - 1 } ) ) \right ] ^ 2 + 2 \sum _ { j = k } \Delta _ \lambda W _ j \Delta _ k W _ k \Big ]$   $= \sum _ { j = 1 } ^ m \mathbb { E } [ ( W ( t _ j ) - W ( t _ j ^ \lambda ) ) ^ 2 ] \mathbb { E } [ ( W ( t _ j ^ \lambda ) - W ( t _ j ^ \lambda ) ) ^ 2 ]$  = {})(1)-ti)\$ (24) )

$$= \lambda ( 1 - \lambda ) \sum _ { j = 1 } ^ n ( t _ j - t _ { j - 1 } ) ^ 2 = \lambda ( 1 - \lambda ) t \Delta \rightarrow 0 , \text { a s } \Delta \rightarrow 0 .$$

## Putting all together, we get the desired result.

## 2) First, by the triangle inequality we have

 $\mathbb { E } ( | I _ \lambda ( t ) | ) \leq \frac { 1 } { 2 } \mathbb { E } ( W ( t ) ^ 2 ) + | \lambda - \frac { 1 } { 2 } | t \leq ( 1 + \lambda ) t < \infty ,$  which shows that  $I _ { \lambda } ( t )$  is integrable for any  $\lambda \in [ 0 , 1 ] .$  By definition,  $I _ { \lambda } ( t )$  is a martingale if and only if  $\mathbb { E } ( I _ { \lambda } ( t ) | \mathcal { F } _ { s } ) = I _ { \lambda } ( s )$  a.s. for all  $0 \leqslant s \leqslant t$ . Let  $0 \leqslant s \leqslant t$  and notice that  $\mathbb { E } ( I _ \lambda ( t ) | \mathcal { F } _ s ) = \frac { 1 } { 2 } \mathbb { E } ( W ( t ) ^ 2 | \mathcal { F } _ s ) + ( \lambda - \frac { 1 } { 2 } ) t .$ 

## We rewrite the first term in the right-hand side as

 $\mathbb { E } ( W ( t ) ^ 2 | \mathcal { F } _ s ) = \mathbb { E } ( ( W ( t ) - W ( s ) ) ^ 2 | \mathcal { F } _ s ) + 2 \mathbb { E } ( W ( s ) ( W ( t ) - W ( s ) ) | \mathcal { F } _ s ) + \mathbb { E } ( W ( s ) ^ 2 | \mathcal { F } _ s ) .$  As  $W ( t ) - W ( s )$  is independent of  $\mathcal { F } _ { s }$  and  $W ( s )$  is  $\mathcal { F } _ { s }$  -measurable, we have almost surely  $\mathbb { E } ( W ( t ) ^ 2 | \mathcal { F } _ s ) = \mathbb { E } ( ( W ( t ) - W ( s ) ) ^ 2 ) + 2 W ( s ) \mathbb { E } ( W ( t ) - W ( s ) ) + W ( s ) ^ 2 = t - s + W ( s ) ^ 2 .$ 

## Therefore, we obtain

 $\mathbb { E } ( I _ \lambda ( t ) | \mathcal { F } _ s ) = \frac { W ( s ) ^ 2 } { 2 } + \frac { 1 } { 2 } ( t - s ) + ( \lambda - \frac { 1 } { 2 } ) t = \frac { W ( s ) ^ 2 } { 2 } + ( \lambda - \frac { 1 } { 2 } ) s + \lambda ( t - s ) = I _ \lambda ( s ) + \lambda ( t - s ) ,$  and we conclude that  $I _ \lambda ( t )$  is a martingale if and only if  $\lambda = 0$ .

## Exercise 3.

Let  $G \in \mathrm { M } ^ 2 ( 0 , T )$  with  $t \mapsto G ( t , \omega )$  continuous for almost every  $\omega$  and consider a partition  $P _ { \Delta } = \{ 0 = t _ 0 <$   $t _ 1 < . . . < t _ { m _ { \Delta } } = T \}$  of  $[ 0 , T ]$  of size  $\Delta \in \{ \frac { T } { t } , k \in \mathbb { N } \}$ , i.e.,  $t _ j = j \Delta$  for  $j = 0 , . . . , m _ { \Delta } = \frac { T } { \lambda } .$ 

## 1) Assume that there exists K > 0 such that

 $| G ( t , \omega ) | \leqslant K \quad \text { f o r a l l } t \in [ 0 , T ]$  and for a.e.  $\omega \in \Omega$ . (0.1)

Show that  $\lim _ { \Delta \rightarrow 0 } \sum _ { j = 1 } ^ { n _ k } C ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) = \int _ 0 ^ T G ( t ) d W ( t ) \quad \ln L ^ 2 .$ 

2) Consider  $A ^ 2 ( 0 , T )$  the space of real value progressively measurable processes  $\{ X _ t \} _ { t \in [ 0 , T ] }$  such that  $\int _ { 0 } ^ { 1 } X _ { s } ^ { 2 } \mathrm { d } s < \infty$  a.s. and assume  $G \in A ^ { 2 } ( 0 , T )$ . Without assuming (3.1), show that

$$\lim _ { \Delta x \rightarrow 0 } \sum _ { j = 1 } ^ { n _ 0 } G ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) = \int _ 0 ^ T G ( t ) \, \mathrm { d } W ' ( t ) \quad \text { i n p r o b a l l i t y . }$$

## Hint: Use the following result:

Let  $G \in \Lambda ^ { 2 } ( 0 , T ) ,$  then  $\forall \epsilon > 0 , ~ \rho > 0$   $\mathbb { P } \left ( \int _ 0 ^ T G ( t ) d W ( t ) \right ) \leq \mathbb { P } \left ( \int _ 0 ^ T G ^ 2 ( t ) d t > \rho \right ) + \frac { \rho } { \epsilon ^ 2 } .$ 

## Solution

• From  $G$  define the step process  $G _ m ( r , \omega ) = \sum _ { j = 1 } ^ m G ( t _ { j - 1 } , \omega ) 1 _ { [ t _ { j - 1 } , t _ j ] } ( r )$  and define

Then, by the Itô isometry we obtain  $I _ m = \mathbb { E } \left [ \left ( \sum _ { j = 1 } ^ { m _ { A } } G ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) - \int _ 0 ^ T G ( t ) d W ( t ) \right ) ^ { - 2 } \right ] .$   $I _ m = \mathbb { E } \left [ \left ( \int _ 0 ^ T ( G _ m ( t ) - G ( t ) ) d W ( t ) \right ) ^ 2 \right ] = \int _ 0 ^ T \mathbb { E } [ G _ m ( t ) - G ( t ) ) ^ 2 d t .$  Due to the assumption (3.1) we have

 $| G _ m ( t , \omega ) - G ( t , \omega ) | ^ 2 \leqslant 2 K ^ 2 \quad \text { f o r a l l } t \in [ 0 , T ] \text { f o r a . e . } \omega \in \Omega . \quad ( 3 . 5 )$  Therefore, applying the dominated convergence theorem we deduce that  $I _ { m } \rightarrow 0$  as  $m \rightarrow \infty$  , which concludes the proof.

• Notice that  $G _ m$  is defined such that

$$\int _ 0 ^ T G _ { m } ( t ) \mathrm { d } W ( t ) = \sum _ { j = 1 } ^ m G ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) .$$

## As G is a.s. continuous, it follows that

 $\int _ 0 ^ 1 | G ( t , \omega ) - G _ m ( t , \omega ) | ^ 2 d t \rightarrow 0 \quad \text { a s } m \rightarrow \infty , \text { f o r a . e . } \omega \in \Omega ,$  - (3.7)

which implies

$$\int _ 0 ^ T | G ( t ) - G _ m ( t ) | ^ 2 d t \rightarrow 0 \quad \text { i n p r o b a b i l i t y } ,$$

i.e.  $\forall \delta , \zeta > 0$  there exists  $\bar { m } _ { \delta , \zeta }$  such that

$$\mathbb { P } \left ( \int _ 0 ^ T ( G ( t ) - G _ m ( t ) ) ^ 2 d t > \delta \right ) < \zeta \quad \text { f o r a l l } m > \bar { m } _ { \delta , C } .$$

Let  $\epsilon > 0$ , by using (3.7) and by setting  $\frac { \rho } { e ^ 2 }$ 

an

$$< \frac { \eta } { 2 } + \frac { \eta } { 2 } = \eta ,$$

which implies

$$\sum _ { j = 1 } ^ { m } G ( t _ { j - 1 } ) ( W ( t _ j ) - W ( t _ { j - 1 } ) ) = \int _ 0 ^ T G _ m ( t ) d W ( t ) \rightarrow \int _ 0 ^ T G ( t ) d W ( t ) \quad \text { i n p r o b a b i l i t y . } \quad ( 3 . 1 0 )$$

## Exercise 4.

(Itô product rule) Consider for  $0 \leqslant t \leqslant T$  the stochastic differentials  $d X _ 1 = F _ 1 d t + G _ 1 d W ,$   $d X _ 2 = F _ 2 d t + G _ 2 d W ,$ 

where  $F _ 1 , F _ 2 \in \mathrm { M } ^ 1 ( 0 , T )$  and  $G _ 1 , G _ 2 \in \mathrm { M } ^ 2 ( 0 , T )$ . Assume that  $X _ 1 ( 0 ) = X _ 2 ( 0 ) = 0$  and let  $F _ 1 , F _ 2 , G _ 1 , G _ 2$  be time independent F (0)-measurable random variables. Without using the Itô formula, show that  $\operatorname { d } ( X _ 1 X _ 2 ) = X _ 2 \mathrm { d } X _ 1 + X _ 1 \mathrm { d } X _ 2 + G _ 1 G _ 2 \mathrm { d } t .$ 

## Solution

For i = 1, 2, we have  $X _ 1 ( t ) = X _ 1 ( 0 ) + \int _ 0 ^ t F _ i d t + \int _ 0 ^ t G _ i d W = F _ i t + G _ i W ' ( t ) .$ 

## Therefore, we obtain

$$\int ( X _ 2 d X _ 1 + X _ 1 d X _ 2 + G _ 1 G _ 2 ) d t
= \int _ 0 ^ T X _ 2 ( F _ 1 d t + G _ 1 d W ) + \int _ 0 ^ T X _ 1 ( F _ 2 d t + G _ 2 d W ) + \int _ 0 ^ T G _ 1 G _ 2 d t
= \int _ 0 ^ T ( X _ 2 F _ 1 + X _ 1 F _ 2 + G _ 1 G _ 2 ) d t + \int _ 0 ^ r ( X _ 2 G _ 1 + X _ 1 G _ 2 ) d W
= F _ 1 \int _ 0 ^ T ( F _ 2 t + G _ 2 W ( t ) ) d t + F _ 2 \int _ 0 ^ T ( F _ 1 t + G _ 1 W ( t ) ) d t + \int _ 0 ^ T G _ 1 G _ 2 d t
+ G _ 1 \int _ 0 ^ r ( F _ 2 t + G _ 2 W ( t ) ) d W + G _ 2 \int _ 0 ^ r ( F _ 1 t + G _ 1 W ( t ) ) d W
= ( F _ 1 F _ 2 + F _ 2 F _ 1 ) \frac { r ^ 2 } { 2 } + G _ 1 G _ 2 r
+ ( F _ 1 G _ 2 + F _ 2 G _ 1 ) ( \int _ 0 ^ T W d t + \int _ 0 ^ T t d W ) + G _ 1 G _ 2 ( 2 \int _ 0 ^ r W d W )
= F _ 1 F _ 2 r ^ 2 + G _ 1 G _ 2 ( r + W ( r ) ^ 2 - r ) + ( F _ 1 G _ 2 + F _ 2 G _ 1 ) r W ( r ) .$$

## Finally, we verify that

$$( X _ 1 X _ 2 ) ( r ) = X _ 1 ( r ) X _ 2 ( r ) = F _ 1 F _ 2 r ^ 2 + G _ 1 G _ 2 ( r + W ( r ) ^ 2 - r ) + ( F _ 1 G _ 2 + F _ 2 G _ 1 ) r W ( r ) ,$$

which completes the proof.

## Exercise 5.

Compute  $\mathbb { E } [ W ( s ) \int _ 0 ^ t W ( u ) \mathrm { d } W ( u ) ]$  and  $\mathbb { E } \left [ W ^ 2 ( s ) \left ( \int _ s ^ t W ( u ) d W ( u ) \right ) ^ 2 \right ]$  for  $0 \leqslant s \leqslant t$ . Recall: If  $\xi \sim \mathcal { N } ( 0 , 1 )$ , then  $\mathbb { E } [ \xi ^ { 4 } ] = 3$ .

## Solution

Let  $s \leq t$ . We have  $W ( s ) = \int _ 0 ^ t 1 _ { [ 0 , s ] } ( v ) d W ( v )$  therefore,

 $\mathbb { E } \left ( W ( s ) \int _ 0 ^ t W ( u ) d W ( u ) \right ) = \mathbb { E } \left ( \int _ 0 ^ t 1 _ { 0 , s } | v ) d W ( v ) \int _ 0 ^ t W ( u ) d W ( u ) \right ) = \int _ 0 ^ t E [ 1 _ { 0 , s } ( u ) W ( u ) ] d u = 0$  If  $t \leqslant s ,$  the same argument leads to the same result. For the second moment, we have  $\mathbb { E } \left [ W ^ 2 ( s ) \left ( \int _ 0 ^ t W ( u ) d W ( u ) \right ) ^ 2 \right ] = \mathbb { E } \left [ \left ( \int _ 0 ^ t W ( u ) W ( u ) d W ( u ) \right ) ^ 2 \right ] = \mathbb { E } \left [ \int _ 0 ^ t W ^ 2 ( u ) d u \right ]$ 

## Recalling that $s \leqslant u$ so that $W ( u ) - W ( s )$ is independent of $W ( s )$ ,

$$\mathbb { E } ( W ^ 2 ( s ) W ^ 2 ( u ) ) = \mathbb { E } [ W ^ 2 ( s ) ( W ( u ) - W ( s ) + W ( s ) ) ^ 2 ]
= \underline { \mathbb { E } } \left [ W ^ 2 ( s ) ( W ( u ) - W ( s ) ) ^ 2 \right ] + 2 \underline { \mathbb { E } [ W ^ 3 ( s ) ( W ( u ) - W ( s ) ) ] } + \mathbb { E } ( W ^ 4 ( s ) ) .
= s ( u - s )$$

We can write  $W ( s ) = \sqrt { s } Z$  where  $Z \sim N ( 0 , 1 )$  and therefore  $\mathbb { E } ( W ^ 4 ( s ) ) = s ^ 2 \mathbb { E } ( Z ^ 4 ) = 3 s ^ 2$ . In conclusion,  $\mathbb { E } ( W ^ { 2 } ( s ) W ^ { 2 } ( u ) ) = s ( u - s ) + 3 s ^ { 2 } \, \mathrm { a n d }$ 

$$\mathbb { E } \left [ W ^ 2 ( s ) \left ( \int _ 0 ^ t W ( u ) d W ' ( u ) \right ) ^ 2 \right ] = \int _ 0 ^ t s ( u - s ) + 3 s ^ 2 d u = \frac { 1 } { 2 } s ( t - s ) ^ 2 + 3 s ^ 2 t t - s ) .$$

## Exercise 6.

Let  $F \colon [ a , b ] \times \mathbb { R } \to \mathbb { R }$  be a continuous function with continuous partial derivatives  $\partial F / \partial t , \partial F / \partial x , 0 ^ { 2 } F / \partial x ^ { 2 }$  and let  $( 0 F / \partial x ) ( t , x ) = f ( t , x )$ . Show the following analogue of the fundamental theorem of the Leibniz- Newton calculus for the Itô calculus

$$\int _ 0 ^ b f ( t , W ( t ) ) d W ( t ) = F ( t , W ( t ) ) \Big | _ 0 ^ b - \int _ a ^ b \left ( \frac { \partial F } { \partial t } ( t , W ( t ) ) + \frac { 1 } { 2 } \frac { \partial f } { \partial x } ( t , W ( t ) ) \right ) d t .$$

In particular, when  $F ( t , x ) = F ( x )$  is independent of  $t ,$  it reads

$$\int _ 0 ^ b f ( W ' ( t ) ) d W ( t ) = F ( W ( t ) ) \Big | _ 0 ^ b - \frac { 1 } { 2 } \int _ 0 ^ b f ( W ( t ) ) d t .$$

Then, use this formula to compute

$$\int _ 0 ^ t W ( s ) e ^ { 2 V ( s ) } d W ( s ) .$$

## Solution

The first result is obtained applying the Itô formula to compute  $\mathrm { d } F ( t ) )$ . Then, let  $f ( x ) = x e ^ x$  , which gives  $F ( x ) = \int _ 0 ^ x y e ^ y d y = ( x - 1 ) e ^ x + 1 ,$   $f ' ( x ) = ( x + 1 ) e ^ x .$ 

The formula yields

$$\int _ 0 ^ t W ( s ) e ^ { W ( s ) } d W ( s ) = ( W ( t ) - 1 ) e ^ { W ( t ) } + 1 - \frac { 1 } { 2 } \int _ 0 ^ t ( 1 + W ( s ) ) e ^ { W ( s ) } d s .$$

## Exercise 7.

Let  $X \in M ^ p ( [ 0 , T ] )$  with  $p \geqslant 2$  and consider the stochastic integral  $I _ t = \int _ 0 ^ { t } X _ s d W _ s$ .

1) Use Itô’s formula to show that

$$| I _ 1 | ^ p = p \int _ 0 ^ t | I _ n | ^ { ( p - 1 } \sec n ( I _ n ) X _ n d W _ n + \frac { 1 } { 2 } p ( p - 1 ) \int _ 0 ^ t | I _ n | ^ { p - 2 } X _ s ^ 2 d s .$$

2) Assume  $| I _ t | \leqslant K$  a.s. for some  $K > 0$ . Deduce that there exists  $c _ p = C ( T , p )$  such that

(e)

for some constant  $c _ p > 0$ .

Hint. Use Doob's martingale and Holder inequalities.

3) Show that 2) works without asking for  $| I _ t | \leqslant K$  a.s. .

Hint. Take  $\tau _ { n } = \mathrm { i n f } \{ t \leqslant T ; | I _ { t } | \geqslant n \}$  and consider the martingale  $I _ { t \wedge \tau _ { n } } .$  Then take the limit for  $n \rightarrow \infty$  and conclude by Fatou’s lemma.

## Solution

1) Let us apply Ito’s formula to the function  $f ( x ) = | x | ^ { p }$  (which is twice differentiable, as  $p \geqslant 2$  ) and to the process  $I$  whose stochastic differential is  $d I _ t = X _ t d W _ t$ . We have  $f ' ( x ) = p \sinh ( x ) | x | ^ { p - 1 } , f ^ { \prime \prime } ( x ) =$   $p ( p - 1 ) | x | ^ { p - 2 }$  , where sgn denotes the sign function ( = 1 for  $x \geqslant 0$  and -1 for  $x < 0$  ). Then by Ito’s formula

2) Let  $I _ t = \int _ 0 ^ t X _ s d W _ s$  and define  $I _ t ^ * = \sec t | I _ s |$ .  $( I _ t ) _ t$  is a square integrable martingale and by Doob’s inequality

$$d | I _ t | ^ { p } = f ' ( I _ t ) d I _ t + \frac { 1 } { 2 } f ' ' ( I _ t ) d \langle I \rangle _ t
= p | I _ s | ^ { p - 1 } \text { s g n } ( I _ s ) X _ s d W _ s + \frac { 1 } { 2 } p ( p - 1 ) | I _ s | ^ { p - 2 } X _ s ^ 2 d s ,$$

i.e., as  $I _ 0 = 0$ ,

$$| I _ t | ^ p = p \int _ 0 ^ t I _ s | ^ { p - 1 } \sec n ( I _ s ) X _ s d W _ s + \frac { 1 } { 2 } p ( p - 1 ) \int _ 0 ^ t I _ s | ^ { p - 2 } X _ s ^ 2 d s .$$

Let us now first assume  $| I _ T ^ * | \leqslant K$  : this guarantees that  $| I _ \cdot | ^ { p - 1 } \sec ( I . ) X . \in M ^ { 2 } ( [ 0 , T ] )$ . Let us take the expectation in (7.1) recalling that the stochastic integral has zero mean. By Hölder's inequality with the exponents  $\frac { p } { 2 }$  and  $\frac { p } { - \gamma }$  , we have

$$\mathbb { E } [ T ' ' ] < \left ( \frac { p } { p - 1 } \right ) ' \mathbb { E } [ I _ n ' ' ] = \frac { 1 } { 2 } \left ( \frac { p } { p - 1 } \right ) ' _ { p - 1 } ' _ { p - 1 } ) ^ p p _ { p - 1 } D \left ( \int _ 0 ^ { p - 2 } X _ 2 ^ { p - 2 } X _ 2 ^ { p - 2 } d s \right )$$

As we assume  $| I _ T ^ * | \leqslant K , \mathbb { E } [ I _ T ^ { * p } ] < + \infty$  and in the previous inequality we can divide by  $\mathbb { E } [ I _ T ^ { * p } ] ^ { 1 - \bar { \nu } }$ , which gives

$$\mathbb { E } [ f ' ' ] ^ 2 < \cos \left [ \left ( \int _ 0 ^ T X _ 2 ^ 2 d x \right ) ^ 2 \right ] ^ 2$$

i.e.

emen((e) evin(five))

3) Let  $\tau _ n = \text { i n f } \{ t \leqslant T ; | I _ t | \geqslant n \}$  ( $\tau ( n ) = T$  if  $\{ t \leqslant T \colon | I _ t | \geqslant n \} = \emptyset ) . ( \tau _ n ) _ n$  is a sequence of stopping times increasing to  $T ,$  as the paths of  $I$  are continuous, hence bounded on  $[ 0 , T ]$ . We have therefore  $I _ { \tau _ { n } \wedge t } \to I _ t$  as  $n \rightarrow \infty$  and

so that one has

## Now, notice that

 $| I _ { t \wedge \tau _ n } | ^ p \leqslant \operatorname { s u p } _ r | I _ { t \wedge \tau _ n } | ^ p = ( I _ { T \wedge \tau _ n } ^ * ) ^ p \quad \text { f o r a l l } t \in [ 0 , T ]$  and for a.e.  $\omega \in \Omega$ ,  $( 7 . 3 )$  hence lim the plim if (T th ) p for all te [0, T] and for a.e. w 2, (7.4) n\to\infty\$ and, by Fatou’s lemma 8 oup line (L. P < Elthninf(tro.) < thniors (t)). (7.5) st By applying (7.5) and (7.2), we have

Finally, again by Hölder’s inequality,

$$\mathbb { E } \left [ \left ( \int _ 0 ^ x [ X _ 0 ^ 2 d s \right ) ^ { \frac { 1 } { 2 } } \right ] < T ^ { \frac { 1 } { 2 } } \Sigma \left [ \int _ 0 ^ x [ X _ n ^ { \prime } d s ] .$$