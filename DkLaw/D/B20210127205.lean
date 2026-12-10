import DkLaw.Basic

namespace DkLaw.D.B20210127205
open DkLaw

def law : Law :=
  ⟨"B20210127205", "/eli/lta/2021/1272", "BEKH",
   "Bekendtgørelse om nedsat afgiftssats på elektricitet, der leveres direkte til fartøjer, som ligger ved kaj i en havn", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210127205
