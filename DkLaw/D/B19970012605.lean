import DkLaw.Basic

namespace DkLaw.D.B19970012605
open DkLaw

def law : Law :=
  ⟨"B19970012605", "/eli/lta/1997/126", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sommertid, fødevareministerium og finansielle virksomheder)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970012605
