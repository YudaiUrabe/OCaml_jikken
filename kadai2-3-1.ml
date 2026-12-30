type exp =
     IntLit of int         (* 整数リテラル *)
  |  Plus of exp * exp     (* 足し算 *)
  |  Times of exp * exp    (* かけ算 *)
  |  Minus of exp * exp
  |  Div of exp * exp


(* eval1 : exp -> int *)
let rec eval1 e =
  match e with
  | IntLit(n)    -> n
  | Plus(e1,e2)  -> (eval1 e1) + (eval1 e2)
  | Times(e1,e2) -> (eval1 e1) * (eval1 e2)
  | Minus(e1,e2) -> (eval1 e1) - (eval1 e2)
  | _ -> failwith "unknown expression"
(* 上のデータ型にDivは入れたが，Eval1にはそれらを評価する手続きはいれていない *)


(* テスト・データ *)
let e0 = IntLit(0)  ;;
let e1 = IntLit(1)  ;;
let e2 = IntLit(2)  ;;
let e3 = Minus(e2,e1) ;;
let e4 = Div(e3,e1) ;;
let e5 = Div(e4,Minus(e4,e4)) ;;
let e6 = Div(e4,Plus(e2,e1)) ;;

let e10 = IntLit(1) ;;
let e11 = Times(IntLit(2),IntLit(3))  ;;
let e12 = Plus(IntLit(1),Times(IntLit(-2),IntLit(3)))  ;;
let e13 = Plus(Times(IntLit(4),Times(IntLit(1),IntLit(10))),IntLit(5)) ;;
let e14 = Times(e2,e3) ;;