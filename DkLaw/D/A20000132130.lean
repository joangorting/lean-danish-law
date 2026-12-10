import DkLaw.Basic

namespace DkLaw.D.A20000132130
open DkLaw

def law : Law :=
  ⟨"A20000132130", "/eli/lta/2000/1321", "LOVH",
   "Lov om ophævelse af lov om fastlæggelse af regler om visse hverv m.v. ved erhvervsskolerne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20000132130
