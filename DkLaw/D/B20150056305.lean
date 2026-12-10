import DkLaw.Basic

namespace DkLaw.D.B20150056305
open DkLaw

def law : Law :=
  ⟨"B20150056305", "/eli/lta/2015/563", "BEKH",
   "Bekendtgørelse om frikommuneforsøg i Odense Kommune vedrørende gebyr for sundhedskort", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150056305
