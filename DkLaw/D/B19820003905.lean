import DkLaw.Basic

namespace DkLaw.D.B19820003905
open DkLaw

def law : Law :=
  ⟨"B19820003905", "/eli/lta/1982/39", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager om offentlige indsamlinger m.v. i Grønland fra ministeriet for Grønland til justitsministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19820003905
