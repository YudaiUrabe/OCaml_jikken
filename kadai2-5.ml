type exp =
     IntLit of int        
  |  Plus of exp * exp    
  |  Times of exp * exp    
  |  Minus of exp * exp
  |  Div of exp * exp
  |  BoolLit of bool        (* 追加分; 真理値リテラル, つまり trueや false  *)
  |  If of exp * exp * exp  (* 追加分; if-then-else式 *)
  |  Eq of exp * exp        (* 追加分; e1 = e2 *)
  |  Greater of exp * exp        (* 追加分; e1 < e2 *)

(* 値の型 *)
type value =
  | IntVal  of int          (* 整数の値 *)
  | BoolVal of bool         (* 真理値の値 *)


eval2b : exp -> value
let rec eval2b e =
  let binop f e1 e2 =
    match (eval2b e1, eval2b e2) with
    | (IntVal(n1),IntVal(n2)) -> IntVal(f n1 n2)
    | _ -> failwith "integer values expected"
  in 

  let trinop
    match 

  in

  match e with
  | IntLit(n)    -> IntVal(n)
  | Plus(e1,e2)  -> binop (+) e1 e2
  | Times(e1,e2) -> binop ( * ) e1 e2
  | Eq(e1,e2)   -> binop (=) e1 e2
  | BoolLit(b) -> BoolVal(b)
  | If(e1,e2,e3) ->
  | _ -> failwith "unknown expression"



(* 
課題１つ目
let _ = binop (+) 3 5;;
*)

(* 
課題２つ目　ざっくり
関数定義外で同じ名前で別のものを定義した際に名前が衝突してしまう．
しかし，衝突を避けるために昔書いたプログラム断片を書き換えをするといったことは避けたいため．
*)




(* テスト
let _ = eval2 (IntLit 1)
let _ = eval2 (IntLit 11)
let _ = eval2 (Plus (IntLit 1, Plus (IntLit 2, IntLit 11)))
let _ = eval2 (Times (IntLit 1, Plus (IntLit 2, IntLit 11)))
let _ = eval2 (If (Eq(IntLit 2, IntLit 11),
                   Times(IntLit 1, IntLit 2),
                   Times(IntLit 1, Plus(IntLit 2,IntLit 3))))
let _ = eval2 (Eq (IntLit 1, IntLit 1))
let _ = eval2 (Eq (IntLit 1, IntLit 2))
let _ = eval2 (Eq (BoolLit true, BoolLit true))
let _ = eval2 (Eq (BoolLit true, BoolLit false))  

   *)