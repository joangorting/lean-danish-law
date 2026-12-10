import DkLaw.Basic

namespace DkLaw.D.B20090131805
open DkLaw

def law : Law :=
  ⟨"B20090131805", "/eli/lta/2009/1318", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til foranstaltninger til beskyttelse og udvikling af den akvatiske fauna og flora", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090131805
