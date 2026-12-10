import DkLaw.Basic

namespace DkLaw.D.B20211000305
open DkLaw

def law : Law :=
  ⟨"B20211000305", "/eli/retsinfo/2021/10003", "BEKH",
   "BL 1-1 Bestemmelser om vedligeholdelse af luftfartøjer, der anvendes til militær-, told-, politi-, eftersøgnings- og rednings-, brandslukning, kystvagts- eller lignende aktiviteter og tjenester Udgave", "BL 1-1, udgave 6",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20211000305
