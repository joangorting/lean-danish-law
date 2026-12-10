import DkLaw.Basic

namespace DkLaw.D.B20210142405
open DkLaw

def law : Law :=
  ⟨"B20210142405", "/eli/lta/2021/1424", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undervisning, herunder omlagt undervisning, i skoleåret 2020/21 i tilfælde, hvor der ikke er nødundervisning som led i forebyggelse og afhjælpning i fo", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210142405
