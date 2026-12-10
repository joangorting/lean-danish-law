import DkLaw.Basic

namespace DkLaw.D.B19810032105
open DkLaw

def law : Law :=
  ⟨"B19810032105", "/eli/lta/1981/321", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Meteorologisk Institut og forsvarets vejrtjeneste fra forsvarsministeriet til ministeriet for offentlige arbejder)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19810032105
