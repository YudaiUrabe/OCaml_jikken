type exp =
     IntLit of int        
  |  Plus of exp * exp    
  |  Times of exp * exp    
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

let rec eval1_bad e =
  match e with
  | IntLit(n)    -> n
  | Plus(e1,e2)  -> (eval1_bad e1) + (eval1_bad e2)
  | _ -> failwith "unknown expression"
  | Times(e1,e2) -> (eval1_bad e1) * (eval1_bad e2)



(* テスト *)
let e11_bad = Times(IntLit(20),IntLit(30))  ;;
let e12_bad = Plus(IntLit(1),Times(IntLit(-20),IntLit(30)))  ;;
let e15_bad = Times (IntLit(3), Times(IntLit(2), IntLit(5))) ;;

eval1(e11_bad);;
eval1_bad(e11_bad);;
eval1(e12_bad);;
eval1_bad(e12_bad);;
eval1(e15_bad);;
eval1_bad(e15_bad);;
















(* let check_outputs a b =
  if a = b 
    then true
else false;; *)

(* let check_outputs a b = a = b;;
と書く方が簡潔だった*)

(* 
check_outputs ((eval1(e15_bad)) (eval1_bad(e15_bad)))
check_outputs eval1(e16) eval1_bad(e16)
check_outputs eval1(e17) eval1_bad(e17) 
*)
