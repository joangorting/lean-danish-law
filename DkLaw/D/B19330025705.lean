import DkLaw.Basic

namespace DkLaw.D.B19330025705
open DkLaw

def law : Law :=
  ⟨"B19330025705", "/eli/lta/1933/257", "BEKH",
   "Bekendtgørelse om anlæg af mergelspor, teglværksspor, roespor, entreprenørspor og lignende spor over eller langs offentlige veje.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19330025705
