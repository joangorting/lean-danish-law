import DkLaw.Basic

namespace DkLaw.D.B20010041505
open DkLaw

def law : Law :=
  ⟨"B20010041505", "/eli/lta/2001/415", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser udstedt i medfør af lov om gasinstallationer og installationer i forbindelse med vand- og afløbsinstallationer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010041505
