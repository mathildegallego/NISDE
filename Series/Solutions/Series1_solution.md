## Series 1 - September 9, 2026

## Exercise 1.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and let  $\{ F _ { n } \} _ { n \geq 1 } \subset \mathcal { F }$  be a countable sequence in  $\mathcal { F } .$  Show that:

i) if  $F _ n \subseteq F _ { n + 1 }$  for all  $n \geq 1$  then  $P \left ( \bigcup F _ n \right ) = \lim _ { n \rightarrow \infty } P ( F _ n )$ , it) if  $F _ n \geq F _ { n + 1 }$  for all  $n \geq 1$  then  $P \left ( \int \limits _ { 1 } ^ { \infty } F _ n \right ) = \lim _ { n \rightarrow \infty } P ( F _ n )$ .

Moreover, show that there exists a sequence  $\{ F _ n ' \} _ { n \geq 1 }$  such that  $F _ i ' \cap F _ j ' = \emptyset$  if  $i \neq j$  and

## FIF\_n,\$

## Solution

Consider the sequence of events An defined by  $A _ 1 = F _ 1$  and  $A _ n = F _ n \setminus F _ { n - 1 }$ . Then by the axioms of probability

$$P ( \prod _ { n = 1 } ^ { \infty } F _ n ) = P ( \sum _ { n = 1 } ^ { \infty } A _ { n j } ) = \sum _ { n = 1 } ^ { \infty } P ( A _ n ) = \lim _ { n \rightarrow \infty } \sum _ { n = 1 } ^ { N } P ( A _ n ) = \lim _ { N \rightarrow \infty } P ( \sum _ { n = 1 } ^ { N } A _ n )
= \lim _ { N \rightarrow \infty } P ( \bigcup _ { n \rightarrow \infty } P ( \bigcup _ { n } F _ n ) = \lim _ { N \rightarrow \infty } P ( F _ N ) .$$

The same result can be obtained for (ii) thanks to

គ្រីសរ-រប្តិស

and then proceeding as in (i). Now let  $\{ F _ n \} _ { n \geq 1 }$  be a sequence of  $\mathcal { F }$ . Define the sequence  $\{ F _ n ^ \prime \} _ { n \geq 1 }$  as  $F _ 1 ^ \prime = F _ 1 , \quad F _ n ' = F _ n \cap \left ( \cup _ { k = 1 } ^ { n - 1 } F _ k \right ) ^ { c } \quad n \geq 2 .$ 

By induction we show that  $\cup _ { n = 1 } ^ { m } F _ { n } ^ { \prime } = \bigcup _ { n = 1 } ^ { n } F _ { n }$  for all  $m \geqslant 1$ . The case  $m = 1$  follows from the definition of  $F _ 1 ^ \prime$ . Then, due to the induction step we have  $\cup _ { m = 1 } ^ { m } F _ { n } ^ { \prime } = ( \cup _ { m = 1 } ^ { m - 1 } F _ { n } ^ { \prime } ) \cup F _ { m } ^ { \prime } = ( \cup _ { n = 1 } ^ { m - 1 } F _ { n } ) \cup ( F _ { m } \cap ( \cup _ { m - 1 } ^ { m - 1 } F _ { n } ) ^ { c } ) = \cup _ { n = 1 } ^ { m } F _ { n } ,$  where we employed the associativity  $A \cup ( B \cap C ) = ( A \cup B ) \cap ( A \cup C ) .$  (1.1)

Now, if  $i < j$  we can write  $F _ j ' = F _ j \cap ( U _ k ^ { j - 1 } F _ k ' ) ^ c$  and since clearly  $F _ i ' \subset \cup _ { k = 1 } ^ { j - 1 } F _ k '$  we have  $F _ i ' \cap F _ j ' = \emptyset$ . The argument is analogous if i > j.

One could alternatively prove the statements using the monotone convergence theorem.

## Exercise 2.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\{ A _ { i } \} _ { i \geq 1 }$  be a sequence of events, i.e.,  $A _ { i } \in \mathcal { F } .$ 

 $i )$  Show that the event  $E = \{ { } ^ { \circ } \mathrm { i n f i n i t e l y }$  many  $A _ { i }$  occur”), denoted lim  ${ \mathrm { s u p } } _ { i \rightarrow \infty } A _ { i } ,$  can be written

## \*-กိပ႔

 $R e m a r k .$  The set  $E$  is often called  $^ { \circ } A _ { i }$  i.o.”, which means  $^ { \circ } A _ { i }$  infinitely often’. ii) Describe the event  $H = \bigcup _ { n = 1 } ^ { \infty } \cap \Big | _ { i = n } ^ { \infty } A _ { i }$ .  $i i i )$  Show that if  $\sum _ { i = 1 } ^ { \infty } P ( A _ { i } ) < \infty$  then  $P ( A _ { i }$  i.o.) = 0 (Borel-Cantelli lemma).

## Solution

 $i )$  Let  $E = \lceil \backslash _ { n = 1 } ^ { \infty } \cup _ { i = n } ^ { \infty } A _ { i } ,$  and set  $F _ { n } = \cup _ { i = n } ^ { \infty } A _ { i } .$  If  $F _ { n }$  occurs, there are some  $A _ { i } \ i \geqslant n$  that occur. If  $E$  occurs, it means that the  $F _ n$  occur for all  $n \geqslant 1$  , as  $E = \cap _ { n = 1 } ^ { \infty } F _ n$ . But if  $F _ n$  occurs for all  $n ,$  it means that infinitely many  $A _ i$  occur. Reciprocally, if infinitely many  $A _ i$  occur, then  $F _ n$  occur for all  $n \geqslant 1$  and then E occurs. We write this as

$$\omega \in E \Leftrightarrow \omega \in F _ n \forall n \geq 1$$

(2.1)

=\forall n>13 innst. wA\_  $\Leftrightarrow | \{ i \text { s . t . } \omega \in A _ i \} | = \infty .$ 

ii) Set  $G _ { n } = \cap _ { i = n } ^ { \infty } A _ { i }$ . If  $G _ { n }$  occurs, all  $A _ { i }$  occur for  $i \geqslant n$ . If  $H = \cup _ { n = 1 } ^ { \infty } G _ { n }$  occurs, there exists a  $n$  such that for  $i \geqslant n$  Ai occur. Consequently,  $H = \{ \exists n \geqslant 1 :$  all  $A _ i$  occur for  $i \geqslant n \}$ . We write this as  $\omega \in H \Leftrightarrow \exists n _ \omega \geqslant 1 \text { s t . } \omega \in G _ n$ 

## → 3m. Int. A vin.

2.3)

this corresponds to the set {”finitely many A}^{ occur”} denoted lim infi\_\infty} A\_{i.

 $i i i )$  Let  $E = \operatorname { l i m } \operatorname { s u p } A _ { i } .$  We have to show that  $P ( E ) = 0 .$  Note that  $F _ { n } = \cup _ { i = n } ^ { \infty } A _ { i }$  satisfies  $F _ { n } \geq F _ { n + 1 }$  and, -0 from the axioms of probability, it follows that

$$P ( E ) = \lim P ( F _ n ) = \lim P ( \cup _ { i = n } ^ \infty A _ i ) .$$

Furthermore,  $P ( \cup _ { i = n } ^ { \infty } A _ { i } ) \leqslant \sum _ { i = n } ^ { \infty } P ( A _ { i } )$  and, from the assumption  $\sum _ { i = 1 } ^ { \infty } P ( A _ { i } ) < \infty$  , we conclude that  $\lim _ { n \rightarrow \infty } P ( \cup _ { i = n } ^ { \infty } A _ { i } ) = 0$  and  $\overline { P ( \overline { { E } } ) } = 0 .$ 

## Exercise 3.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $X \colon \Omega \to \mathbb { R } ^ { n }$  be an  $n$ -dimensional random variable. Show that  $\mathcal { F } ( X ) = \{ X ^ { - 1 } ( B ) \colon B \in \mathcal { B } \}$  , where  $\mathcal { B }$  is the Borel  $\sigma$ -algebra on  $\mathbb { R } ^ n$  , is a  $\sigma$ -algebra. Observe that  $\mathcal { F } ( X )$  is the smallest  $\sigma$ -algebra with respect to which  $X$  is measurable.

## Solution

We check the properties of a  $\sigma$ -algebra.

 $i ) \ \Omega = X ^ { - 1 } ( \mathbb { R } ^ { n } )$  and as  $\mathbb { R } ^ { n } \in \mathcal { B }$  then  $\Omega \in \mathcal { F } ( X ) .$  ii) Let  $F \in \mathcal { F } ( X )$ . Then there exists  $B \in \mathcal { B }$  such that  $F = X ^ { - 1 } ( B )$ . Hence  $F ^ c = ( X ^ { - 1 } ( B ) ) ^ c = \{ \omega \in \Omega : X ( \omega ) \notin B \} = \{ \omega \in \Omega : X ( \omega ) \in B ^ c \} = X ^ { - 1 } ( B ^ c ) ,$ 

and as  $B ^ c \in \mathcal { B }$  then  $F ^ c \in \mathcal { F } ( X )$ .

 $i i i )$  Let  $\{ F _ { i } \} _ { i \geq 1 } \subset \mathcal { F } ( X )$ . Then there exist  $\{ B _ { i } \} _ { i \geq 1 } \subset \mathcal { B }$  such that  $F _ { i } = X ^ { - 1 } ( B _ { i } )$  for all  $i \geqslant 1$ . Then  $\cup _ i F _ i = \cup _ i \{ \omega \in \Omega : X ( \omega ) \in B _ i \} = \{ \omega \in \Omega : X ( \omega ) \in \cup _ i B _ i \} = X ^ { - 1 } ( \cup _ i B _ i ) ,$  and as  $\cup _ i B _ i \in \mathcal { B }$  then  $\cup _ i F _ i \in \mathcal { F } ( X )$ .

## Exercise 4.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space,  $\{ X _ { n } \} _ { n \geq 1 }$  be a sequence of real-valued random variables  $X _ { n } \colon \Omega \to \mathbb { R }$  and  $X \colon \Omega \to \mathbb { R }$  be another real-valued random variable. Denote by  $F _ { n }$  and  $F$  the distribution function of  $X _ { n }$  and X, respectively, and recall the following notions of convergence of random variables:

•  $X _ n \rightarrow X$  in  $\operatorname { L } ^ 2$  if  $\mathbb { E } [ | X _ n - X | ^ 2 ] \rightarrow 0$  as  $n \rightarrow \infty$ ,  
•  $X _ n \rightarrow X$  in probability if for all  $\epsilon > 0$  it holds  $P ( | X _ n - X | > \epsilon ) \rightarrow 0$  as  $n \rightarrow \infty ,$   
•  $X _ n \rightarrow X$  in distribution if  $\mathbb { E } [ g ( X _ n ) ] \rightarrow \mathbb { E } [ g ( X ) ]$  as  $n \rightarrow \infty$ , for any  $g \in C _ b ^ 0 ( \mathbb { R } )$ .  $i )$  Prove that  $X _ { n } \to X$  in  $\mathrm { L } ^ { 2 }$  implies  $X _ { n } \to X$  in probability.  $i i )$  Show that if  $X _ { n } \to X$  in probability, then one can extract a subsequence from  $X _ { n }$  a.s converging to  $X .$  (Hint. Use Borel-Cantelli) Prove also the following implication:  $X _ n \rightarrow X$  in probability if and only if for every subsequence  $X _ { n _ { k } }$  one can extract a further subsequence  $X _ { n _ { k _ { k } } }$  a.s converging to  $X$   $i i i )$  Prove that  $X _ { n } \to X$  in probability implies  $X _ { n } \to X$  in distribution. iv) Show that if  $X _ { n } \rightarrow X$  in distribution, then  $\lim _ { n \rightarrow \infty } F _ { n } ( x ) = F ( x )$  for all  $x$  such that  $F$  is continuous  $H i n t .$  Let  $\epsilon > 0$  and show that for all  $n \geqslant 1$   $F ( x - \epsilon ) - P ( | X _ n - X | > \epsilon ) \leqslant F _ n ( x ) \leqslant F ( x + \epsilon ) + P ( | X _ n - X | > \epsilon ) .$   $v )$  By providing a counterexample show that  $X _ { n } \to X$  in probability does not imply  $X _ { n } \to X$  in  $\mathrm { L } ^ { 2 } .$   $v i ) \,$  By providing a counterexample show that  $X _ { n } \rightarrow X$  in distribution does not imply  $X _ { n } \to X$  in probability.

## Solution

 $i )$  Fix  $\epsilon > 0$ . Using Markov’s inequality, we have  $P ( | X _ n - X | > \epsilon ) = P ( | X _ n - X | ^ 2 > \epsilon ^ 2 ) \leqslant \frac { 1 } { \epsilon ^ 2 } \mathbb { E } [ | X _ n - X | ^ 2 ] \rightarrow 0 .$ 

 $i i )$  Via the property of convergence in probability, one has that for all  $k \geqslant 1 ,$  there exists  $\bar { n }$  such that for all  $n > \bar { n }$  one has  $P ( | X _ n - X | > \frac { 1 } { \nu } ) \leqslant 2 ^ { - k }$ . Therefore, one can extract a subsquence  $( X _ { n _ k } ) _ k$  such that  $P ( | X _ { n _ { k } } - X | > \frac { 1 } { \nu } ) \leqslant 2 ^ { - k }$  for all  $k .$  Applying Borel-Cantelli’s lemma, one gets the thesis. For the second part of the claim, if  $X _ n \rightarrow X$  in probability, then thanks to properties of convergent sequences any arbitrary subsequence  $X _ { n _ { k } }$  of  $X _ { n }$  converges in probability to  $X$  and, therefore, one can extract a subsequence  $X _ { n _ { k } }$  of  $X _ { n _ { k } }$  converging a.s. to  $X$ . Conversely, suppose by contradiction that  $X _ { n } \gg X$  in probability. Then, by definition, there exist  $\varepsilon$  and  $\delta > 0$  and a subsequence  $X _ { n _ { k } } ,$  such that  $P ( | X _ { n _ { k } } - X | > \varepsilon ) \geqslant \delta$  for all  $k .$  But from  $X _ { n _ { k } }$  we cannot choose an a.s. convergent subsequence to  $X .$ 

 $i i i )$  According to point  $( i i ) ,$  we have that if  $X _ { n } \to X$  in probability, then for every subsequence  $X _ { n _ { k } }$  we can extract an a.s subsequence  $X _ { n _ { k _ { 1 } } }$  convergent to  $X$ . For any arbitrary continuous function  $g$ , we have that  $g ( X ) _ { n _ { k _ { h } } } )$  converges a.s. to  $g ( X )$ . Therefore, for the same point ii),  $g ( X _ n )$  converges in probability to  $g ( X )$ . Then, by boundness and continuity of any  $g \in C _ b ^ 0 ( \mathbb { R } )$  and defining  $A _ n = \{ \omega \ : \ | g ( X _ n ) - g ( X ) | < \frac { 5 } { 2 } \}$ , from the convergence  $g ( X _ { n } ) \to g ( X )$  we have that for any  $\varepsilon > 0 , \exists n _ { \varepsilon }$  :

$$P \left ( | g ( X _ n ) - g ( X ) | > \frac { \varepsilon } { 2 } \right ) < \frac { g } { 2 | g | \omega | } , \quad \forall n \geq n _ \varepsilon$$

and

$$| \mathbb { E } [ g ( X _ n ) ] - \mathbb { E } [ g ( X ) ] | \leqslant \mathbb { E } [ | g ( X _ n ) - g ( X ) | ]$$

$$\leq \frac { \varepsilon } { 2 } P ( A _ n ) + \| g \| _ { \infty } P ( A _ n ^ C ) \leq \frac { \varepsilon } { 2 } \cdot 1 + \| g \| _ { \infty } \frac { \varepsilon } { 2 \| g \| _ { \infty } } = \varepsilon , \quad \forall g \in C _ b ^ 0 ( R ) , \quad \frac { ( 4 . 1 ) } { 2 }$$

which shows  $\lim _ { n \rightarrow \infty } \mathbb { E } [ g ( X _ n ) ] = \mathbb { E } [ g ( X ) ]$ .

iv) Fix  $\epsilon > 0$  and let  $x$  be a point where  $F$  is continuous. Then

$$F _ n ( x ) = P ( X _ n \leqslant x )$$

= P(X\_nx (X{n-X|e)+P(X\_n\_t |X\_{n-Xe)  $\leq P ( | X _ n - X | > \epsilon ) + P ( X \leq x + \epsilon )$   $= P ( | X _ n - X | > \epsilon ) + F ( x + \epsilon ) ,$ 

and

$$F ( x - \epsilon ) = P ( X \leqslant x - \epsilon )
= P ( X \leqslant x - \epsilon , | X _ n - X | > \epsilon ) + P ( X \leqslant x - \epsilon , | X _ n - X | \leqslant \epsilon )
\leq P ( | X _ n - X | > \epsilon ) + P ( X _ n \leq x )
= P ( | X _ n - X | > \epsilon ) + F _ n ( x ) .$$

Therefore, for all  $n \geqslant 1$ 

$$F ( x - \epsilon ) - P ( | X _ n - X | > \epsilon ) \leqslant F _ n ( x ) \leqslant F ( x + \epsilon ) + P ( | X _ n - X | > \epsilon ) .$$

Hence, taking the limit as  $n \rightarrow \infty$  and by convergence in probability we have

$$F ( x - \epsilon ) \leq \lim _ { n \rightarrow \infty } \operatorname { l i m } \operatorname { i n f } F _ n ( x ) \leqslant \operatorname { l i m s u p } F _ n ( x ) \leqslant F ( x + \epsilon ) .$$

Since  $F$  is continuous in  $x , \lim _ { \epsilon \rightarrow 0 } F ( x - \epsilon ) = \lim _ { \epsilon \rightarrow 0 } F ( x + \epsilon ) = F ( x )$  , so taking the limit  $\epsilon \rightarrow 0$  in (4.3) shows that  $\lim _ { n \rightarrow \infty } F _ n ( x ) = F ( x )$ .

v) Consider  $U \sim$  Unif(0,1) and  $X _ n = \sqrt { n } \chi _ { [ 0 , 1 / n ] } ( U )$ . We have

$$P ( | X _ n - 0 | > \epsilon ) = P ( \sqrt { n } \chi _ { [ 0 , 1 / n ] } ( U ) > \epsilon ) = P ( \chi _ { [ 0 , 1 / n ] } ( U ) > \epsilon / \sqrt { n } )
\leq P ( \chi _ { ( 0 , 1 / n ) } ( U ) > 0 ) = P ( 0 \leqslant U \leqslant 1 / n ) = \frac { 1 } { n } \rightarrow 0 ,$$

hence  $X _ n \rightarrow 0$  in probability but  $\mathbb { E } ( | X _ n - 0 | ^ 2 ) = \int _ 0 ^ { 1 / n } n \, d s = 1$  for all  $n \geq 1$ , so  $X _ n$  does not converge to 0 in L2.

 $v i )$  Let  $X \sim N ( 0 , 1 ) , \, X _ n = - X$  for all  $n \geqslant 1$ . Then  $X _ n$  is  $N ( 0 , 1 )$  and hence  $F _ n ( x ) = F ( x )$  for all  $n \geqslant 1$ , but  $P ( | X _ n - X | > \epsilon ) = P ( 2 | X | > \epsilon ) = \frac { 2 } { \sqrt { 2 \pi } } \int _ { x _ 2 } ^ { \infty } e ^ { - \frac { \pi ^ 2 } { 2 } } d s \neq 0 .$ 

## Exercise 5.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\{ X _ { n } \} _ { n }$  a sequence of  $\mathbb { R } ^ { d }$  valued random variables with Gaussian distribution  $\mu _ { X _ n } = \mathcal { N } ( m _ n , \Sigma _ n )$  on  $\left ( \mathbb { R } ^ d , \mathcal { B } ( \mathbb { R } ^ d ) \right )$  for all  $n$ .

 $i )$  Show that if  $m _ { n } \to m$  and  $\Sigma _ { n } \to \Sigma$  for  $n \to \infty ,$  then  $X _ { n } \to X$  in distribution, where  $X$  has distribution  $\mathcal { N } ( m , \Sigma ) .$  ii) Show that if  $X _ n \rightarrow X$  in  $L ^ 2$  , then  $\mu _ X$  is Gaussian.  $i i i )$  Show that if  $X _ { n } \to X$  in distribution, then  $\mu _ { X }$  is Gaussian.

Hint. Recall that a family of probability measure  $\{ \mu _ { n } \} _ { n }$  is called tight if for any  $\epsilon > 0 ,$  there exists a compact set  $K _ { \epsilon }$  such that for all  $\mu _ { n }$  one has  $\mu _ { n } ( K _ { \epsilon } ) > 1 - \epsilon$ . Moreover, for  $\mathbb { R } ^ { d }$ -valued random variables, one has that a sequence of weakly convergent probability measures is tight (Prokhorov’s Theorem). Use this information to prove by contradiction that both  $m _ { n } , \Sigma _ { n }$  are bounded sequences and contain converging subsequences.

Remark. If  $X \colon \Omega \to \mathbb { R } ^ { d }$  has Gaussian distribution  $\mu _ { X } = \mathcal { N } ( m , \Sigma )$  , then its characteristic function is

$$\hat { \mu } ( t ) : = \mathbb { E } [ e ^ { i X ^ { \top } t } ] = \exp \{ i m ^ { \top } t - \frac { 1 } { 2 } t ^ { \top } \Sigma t \} , \quad \text { f o r } t \in \mathbb { R } ^ d .$$

## Moreover, one has that

• if  $\mu _ n \rightarrow \mu$ , (equivalently  $X _ n \rightarrow X$  in distribution), then  $\hat { \mu } _ n ( t ) \rightarrow \hat { \mu } ( t ) , \quad \forall t \in \mathbb { R } ^ d$   
• if  $\hat { \mu } _ n ( t ) \to \psi ( t ) , \quad \forall t \in \mathbb { R } ^ d$  and  $\psi ( t )$  is continuous at  $t = 0$ , then  $\psi$  is the characteristic function of a probability distribution  $\mu$ , and  $\mu _ n \rightarrow \mu$ .

## Solution

i)  $\mu _ { X _ n } = \mathcal { N } ( m _ n , \Sigma _ n )$  implies  $\hat { \mu } _ n ( t ) = e ^ { i m _ n t - \frac { 1 } { 2 } t ^ { \top } \Sigma _ n t }$ . Clearly, if  $n \rightarrow + \infty$ , then  $\hat { \mu } _ n ( t ) \rightarrow \hat { \mu } ( t ) : = \mathbb { E } [ e ^ { i X ^ { i } t } ] =$   $\exp \{ i m ^ \top t - \frac { 1 } { 2 } t ^ \top \Sigma t \}$ , for all  $t \in \mathbb { R } ^ d$ . Moreover,  $\hat { \mu } ( t )$  is continuous at zero and corresponds to the characteristic function of a random variable X with distribution  $\mathcal { N } ( m , \Sigma )$ , hence  $\mu _ { X _ { n } } \to \mathcal { N } ( m , \Sigma )$ , equivalently  $X _ n \rightarrow X$  in distribution. ii) Since  $X _ n \rightarrow X$  in  $L ^ 2$  we have - \$m\_n ={E}[X\_n}]{E}[X]: \$ S = E(X-EX X X ^Cov(X): 02 Moreover, since x → e^{} is Lipschitz, then \$E[ene{EX-X{})^tt\_n\_20, n. (5.3) Hence  $\hat { \mu } ( t ) : = \mathbb { E } [ e ^ { i X ^ { \top } t } ] = \lim _ { n \rightarrow + \infty } \mathbb { E } [ e ^ { i X _ n t } ] = \lim _ { n \rightarrow + \infty } \exp \{ i m _ n ^ { \top } t - \frac { 1 } { 2 } t ^ { \top } \Sigma _ n t \} = \exp \{ i m ^ { \top } t - \frac { 1 } { 2 } t ^ { \top } \Sigma t \} ,$  and  $X$  has Gaussian distribution  $\mathcal { N } ( m , \Sigma )$ .  $i i i )$  By contradiction, suppose  $\mathrm { s u p } _ { n } | m _ { n } | = + \infty .$  Then, for all  $M > 0$  , there exists  $\hat { n }$ , such that for all  $n \geqslant \hat { n }$  one has  $| m _ n | \geqslant M$ . Since for a Gaussian measure  $\mathcal { N } ( m _ n , \Sigma _ n )$  one has  $\mathbb { P } ( | X _ n | > | m _ n | ) \geqslant \frac { 1 } { 2 }$  , we conclude that  $\mathbb { P } ( | X _ n | > M ) \geqslant \frac { 1 } { 2 }$ . But this fact contradicts tightness, hence  $\sec _ n | m _ n | < + \infty$ . One can prove  $\sec _ n | \Sigma _ n | < + \infty$  in a similar way. As both sequences  $m _ n , \, \Sigma _ n$  are bounded, one can extract convergent subsequences  $m _ { n _ { k } } , \, \Sigma _ { n _ { k } }$  and call their limit  $m , \, \Sigma ,$  respectively. Since  $X _ { n }$  is converging in distribution to X, it follow that for all t

$$\mathbb { E } [ e ^ { i X ^ { \top } t } ] = \lim _ { n \rightarrow + \infty } \mathbb { E } [ e ^ { i X _ n ^ { \top } t } ] = \lim _ { n _ { k \rightarrow + \infty } \infty } \mathbb { E } [ e ^ { i X _ { n + 1 } ^ { \top } } ] = \exp \{ i m ^ { \top } t - \frac { 1 } { 2 } t ^ { \top } \Sigma t \} ,$$

hence  $X \sim \mathcal { N } ( m , \Sigma )$ .

## Exercise 6.

Let  $( \Omega , \mathcal { F } , P )$  be a probability space and  $\mathcal { G } \subseteq \mathcal { F }$  be a  $\sigma$ -algebra. Let  $X , Y \colon \Omega \to \mathbb { R }$  be integrable random variables on \Omega. Using the definition of conditional expectation of random variables given a \sigma-algebra, prove the following statements.

 $i ) \ \mathbb { E } ( a X + b Y | \mathcal { G } ) = a \mathbb { E } ( X | \mathcal { G } ) + b \mathbb { E } ( Y | \mathcal { G } )$  a.s. for  $a , b \in \mathbb { R } .$  ii) If  $X$  is  $\mathcal { G }$ -measurable then  $\mathbb { E } ( X | \mathcal { G } ) = X$  a.s.  $i i i )$  If  $X$  is  $\mathcal { G }$ -measurable and  $X Y$  is integrable then  $\mathbb { E } ( X Y | \mathcal { G } ) = X \mathbb { E } ( Y | \mathcal { G } )$  a.s. iv) If  $X$  is independent of  $\mathcal { G }$  then  $\mathbb { E } ( X | \mathcal { G } ) = \mathbb { E } ( X )$  a.s.  $v )$  If  $\mathcal { H }$  is a  $\sigma$ -algebra such that  $\mathcal { H } \subseteq \mathcal { G }$  then  $\mathbb { E } ( X | \mathcal { H } ) = \mathbb { E } ( \mathbb { E } ( X | \mathcal { G } ) | \mathcal { H } ) = \mathbb { E } ( \mathbb { E } ( X | \mathcal { H } ) | \mathcal { G } )$  a.s. vi) If  $X \leqslant Y$  a.s. then  $\mathbb { E } ( X | \mathcal { G } ) \leqslant \mathbb { E } ( Y | \mathcal { G } )$  a.s.

## Solution

 $i )$  It is clear that  $Z = a \mathbb { E } ( X | \mathcal { G } ) + b \mathbb { E } ( Y | \mathcal { G } )$  is  $\mathcal { G }$ -measurable. Moreover, using the definition of conditional expectation,  $Z$  satisfies for any  $A \in \mathcal { G }$   $\int _ A Z d P = a \int _ A X d P + b \int _ A Y d P = \int _ A ( a X + b Y ) d P .$ 

Hence, we conclude that  $Z = \mathbb { E } ( a X + b Y | \mathcal { G } )$  by the uniqueness of the conditional expectation.

ii)  $Z = X$  satisfies the two conditions of the definition of  $\mathbb { E } ( X | \mathcal { G } ) ,$  hence  $Z = \mathbb { E } ( X | \mathcal { G } )$  by uniqueness. iii) Note that as  $X$  is g-measurable,  $Z = X \mathbb { E } ( Y | \mathcal { G } )$  is  $\mathcal { G }$ -measurable. We prove the result for a simple function  $X = \sum _ { i = 1 } ^ { n } g _ { i } \chi _ { G _ { i } } ,$  where  $\{ G _ { i } \} \subset \mathcal { G } .$  Note that for  $A \in \mathcal { G } ,$   $\int _ A Z d P = \sum _ { i = 1 } ^ n g _ i \int _ { A _ { Y _ 1 C _ i } } \mathbb { E } ( Y | \mathcal { G } ) d P = \sum _ { i = 1 } ^ n g _ i \int _ { A _ { X _ 1 C _ i } Y d P = \int _ A X Y d P ,$  and we conclude that  $Z = \mathbb { E } ( X Y | \mathcal { G } )$ . The general result is then obtained by approximation with simple functions, applying the monotone convergence theorem and considering the positive and negative parts. iv) For  $Z = \mathbb { E } ( X )$  and  $A \in \mathcal { G }$  , using the independence we have  $\int _ A Z d P = \mathbb { E } ( X ) P ( A ) = \mathbb { E } ( X ) \mathbb { E } ( \chi _ { A } ) = \mathbb { E } ( X _ { X A } ) = \int _ A X \, d P ,$ 

and therefore  $Z = \mathbb { E } ( X | \mathcal { G } )$ .

v) First note that as  $\mathcal { H } \subset \mathcal { B } ( X | \mathcal { H } )$  is g-measurable. Using ii), it is clear that  $\mathbb { E } ( \mathbb { E } ( X | \mathcal { H } ) | \mathcal { G } ) =$   $\mathbb { E } ( X | \mathcal { H } )$ . Now, for any  $A \in \mathcal { H }$  it holds  $\int _ A Z d P = \int _ A X \, d P = \int _ A \mathbb { E } ( X | \mathcal { G } ) \, d P$  , because also  $A \in \mathcal { G }$ . We conclude that  $Z = \mathbb { E } ( \mathbb { E } ( X | \mathcal { G } ) | \mathcal { H } )$ .  $v i )$  We prove it by contradiction. Consider the event  $A = \{ \mathbb { E } ( X \mid \mathcal { G } ) > \mathbb { E } ( Y \mid \mathcal { G } ) \} \in \mathcal { G } .$  Then, by  $i )$  we rewrite  $A = \{ \mathbb { E } ( X - Y \mid \mathcal { G } ) > 0 \}$ . Assume by contradiction that  $P ( A ) > 0$  and denote  $Z = \mathbb { E } ( X - Y \mid \mathcal { G } )$ . Then, clearly

$$\int Z \, d P > 0 .$$

On the other hand, since  $X \leqslant Y$  a.s. and by definition of conditional expectation,

$$\int _ A Z d P = \int _ A ( X - Y ) \, d P \leq 0 ,$$

which gives a contradiction. Hence  $P ( A ) = 0$  and  $\mathbb { E } ( X \mid \mathcal { G } ) \leqslant \mathbb { E } ( Y \mid \mathcal { G } )$  a.s.