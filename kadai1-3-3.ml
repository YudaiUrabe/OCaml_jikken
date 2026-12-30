let rec aux_prime_check m count =
  (* let count = m in  *)
  if m <= 1
    then false
else if count = 2
  then true

else if (m mod (count - 1)) = 0
  then false
else aux_prime_check m (count - 1);;

let rec prime_check m = aux_prime_check m m

  (* int -> bool
素数：１とそれ自身以外では割り切れない．
方針：m以下の数全てで割ってみる．

　まず，mが１以下はFalseを返す．
countという変数にmの値を保存する．
mをcount-1で割ってみる．これを，count=２になるまで繰り返して，一度でも割り切れたら，False. 
そうでなければTrue. *)




let rec aux_prime n k num =
   if prime_check num = true
    then  
      (* k = k + 1 *)
      if k = n
        then num
      else aux_prime n (k + 1) (num + 1)
    else
      aux_prime n k (num + 1);;

let rec prime n = aux_prime (n - 1) 0 2;;

(* 
    （２から順に）素数チェックを一個ずつして，一回するごとにtrue（つまり素数）だったらkの値を増やす，
    k=nになったら，その時のnumを返す．
kはこれまでに読んだ素数の個数
    *)




    
(* 
途中のメモ
0->2, 
1->2 *)