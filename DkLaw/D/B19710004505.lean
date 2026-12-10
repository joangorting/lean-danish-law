import DkLaw.Basic

namespace DkLaw.D.B19710004505
open DkLaw

def law : Law :=
  ⟨"B19710004505", "/eli/lta/1971/45", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Hærens arkiv)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710004505
