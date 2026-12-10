import DkLaw.Basic

namespace DkLaw.D.B20190067505
open DkLaw

def law : Law :=
  ⟨"B20190067505", "/eli/lta/2019/675", "BEKH",
   "Bekendtgørelse om adgang som selvstuderende for personer under 25 år til at aflægge prøve i fag i almen voksenuddannelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190067505
