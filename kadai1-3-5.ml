(* 整数リストに対する Quick Sort Algorithm を実装せよ。 *)

let rec makelist lst pivot =
  


受け取ったリストの各要素に対して，第二引数で比較して，新しいリストを作る関数．


let rec aux_quicksort lst (List.nth lst 0) =
  (* let pivot = List.nth lst 0 in *)
  Lits.map (fun ) lst
     与えられたlstの各要素に対してpivotと大小比較をして，
  let smaller_lst
    小リストを作る
      この中でaux_quicksortを再度呼び出す．
  let bigger_lst
    大リストを作る
      この中でaux_quicksortを再度呼び出す．
  

(* aux_quicksortは，基準を選ぶ，大小比較をする，並び替えるの3つをするものと考えようかな *)



List.nth xs n      (* n番目の取得 *)
List.map f xs      (* 全要素に関数を適用 *)
List.map (fun x -> x + 1) [1; 2; 3] ;;

(* クイックソート：
基準値をランダムに？決める（今回は受け取ったリストの先頭を基準値にしている）
基準値より大きいグループと小さいグループに分ける
基準値の場所はそのままで，
  さらに，大きいグループ，小さいグループそれぞれで基準値を決める．
二つのグループ内で，再び基準値より大きいグループと小さいグループに分ける
グループの個数が２個になったら，その大小を並び替えたら，停止する．

つまり，「基準値を決める＆それを元に各要素を大小比較して，引数のリストを並び替える」を，リスト長が２になるまで続ける． *)


int list -> int list
[2; 3; 1] のように，長さ・要素不明のリストが入力として与えられる．



let quicksort lst = aux_quicksort lst ~~~;;
