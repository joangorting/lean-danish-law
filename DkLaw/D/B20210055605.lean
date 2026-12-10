import DkLaw.Basic

namespace DkLaw.D.B20210055605
open DkLaw

def law : Law :=
  ⟨"B20210055605", "/eli/lta/2021/556", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om krav om test ved rejser til og fra Bornholm", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210055605
