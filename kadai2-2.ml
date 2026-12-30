type exp =
     IntLit of int         (* 整数リテラル *)
  |  Plus of exp * exp     (* 足し算 *)
  |  Times of exp * exp    (* かけ算 *)
  |  Minus of exp * exp
  |  Div of exp * exp

  
(* テスト
let e0 = IntLit(0)  ;;
let e1 = IntLit(1)  ;;
let e2 = IntLit(2)  ;;
let e3 = Minus(e2,e1) ;;
let e4 = Div(e3,e1) ;;
let e5 = Div(e4,Minus(e4,e4)) ;;
let e6 = Div(e4,Plus(e2,e1)) ;; *)

let is_literal e = 
  match e with
  | IntLit _ -> true
  | _ -> false;;

(* テスト
is_literal e0;;
is_literal e1;;
is_literal e3;;
is_literal e4;;
is_literal e5;; *)

  (* 
  パターンマッチではなくif thenで考えようとしていた残骸

  if e = IntLit
    then true
  else false;; *)

  (* if (exp = IntLit)
    then true
  else false;; *)