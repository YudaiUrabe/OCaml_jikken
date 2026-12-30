let absolute x y =
  ((abs x) , (abs y));;

  (* if x < 0
    then - x
else y < 0
then - y;; *)

let rec gcd a b = 
  let (x, y) = absolute a b in
    if x = 0
      then y
    else
      if y = 0
        then x
      else
        if x = y
          then x
        else 
          if x > y
            then gcd (x - y) y
          else
            gcd x (y - x);;