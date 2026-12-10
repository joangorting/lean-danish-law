import DkLaw.Basic

namespace DkLaw.D.B19950073905
open DkLaw

def law : Law :=
  ⟨"B19950073905", "/eli/lta/1995/739", "BEKH",
   "Bekendtgørelse for Færøerne om Landslægens opgaver i forhold til dag- og døgninstitutioner m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950073905
