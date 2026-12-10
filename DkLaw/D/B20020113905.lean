import DkLaw.Basic

namespace DkLaw.D.B20020113905
open DkLaw

def law : Law :=
  ⟨"B20020113905", "/eli/lta/2002/1139", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til lov om erstatning fra staten til ofre for forbrydelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020113905
