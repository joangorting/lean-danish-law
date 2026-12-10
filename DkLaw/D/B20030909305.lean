import DkLaw.Basic

namespace DkLaw.D.B20030909305
open DkLaw

def law : Law :=
  ⟨"B20030909305", "/eli/retsinfo/2003/9093", "BEKH",
   "Bekendtgørelse om begrænsning af støjgener fra kontrollerede flyvepladser (BL 3-40, 2. udgave)", "BL 3-40, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030909305
