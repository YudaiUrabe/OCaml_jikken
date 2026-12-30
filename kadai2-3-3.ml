type exp =
     IntLit of int        
  |  Plus of exp * exp    
  |  Times of exp * exp    
  |  Minus of exp * exp
  |  Div of exp * exp
  (* | Dummy of exp * exp *)

 (* eval1 : exp -> int *)
let rec eval1 e =
  match e with
  | IntLit(n)    -> n
  | Plus(e1,e2)  -> (eval1 e1) + (eval1 e2)
  | Times(e1,e2) -> (eval1 e1) * (eval1 e2)
  | Minus(e1,e2) -> (eval1 e1) - (eval1 e2)
  | Div(e1,e2) -> 
    if eval1 e2 = 0
      then failwith "unknown expression"
    else (eval1 e1) / (eval1 e2)
  (* | _ -> failwith "unknown expression" *)

let e20 = Minus(IntLit(2),IntLit(3))  ;;
let e21 = Div(IntLit(6),IntLit(3))  ;;
let e22 = Times(IntLit(1),Minus(IntLit(-2),IntLit(3)))  ;;
let e23 = Plus(Times(IntLit(4),Minus(IntLit(1),IntLit(10))),IntLit(5)) ;;
let e24 = Div(Times(e22,e23),IntLit(0)) ;;

eval1(e20);;
eval1(e21);;
eval1(e22);;
eval1(e23);;
eval1(e24);;