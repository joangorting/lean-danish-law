import DkLaw.Basic

namespace DkLaw.D.B20180028505
open DkLaw

def law : Law :=
  ⟨"B20180028505", "/eli/lta/2018/285", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om personligt sikkerhedsudstyr, der anvendes på færdselslovens område (cykelhjelme, personreflekser m.m.)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180028505
