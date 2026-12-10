import DkLaw.Basic

namespace DkLaw.D.B19870044405
open DkLaw

def law : Law :=
  ⟨"B19870044405", "/eli/lta/1987/444", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Regelfastsættelse i henhold til § 6, stk. 2, i lov om miljøbeskyttelse)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870044405
