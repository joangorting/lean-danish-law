import DkLaw.Basic

namespace DkLaw.D.B20210001505
open DkLaw

def law : Law :=
  ⟨"B20210001505", "/eli/lta/2021/15", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidig regulering af budget- og bevillingsmæssige forhold som værn mod visse økonomiske dispositioner forud for påtænkt udspaltning ved etablering", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210001505
