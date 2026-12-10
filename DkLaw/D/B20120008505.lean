import DkLaw.Basic

namespace DkLaw.D.B20120008505
open DkLaw

def law : Law :=
  ⟨"B20120008505", "/eli/lta/2012/85", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til foranstaltninger til beskyttelse og udvikling af den akvatiske fauna og flora", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120008505
