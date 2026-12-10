import DkLaw.Basic

namespace DkLaw.D.B19600002103
open DkLaw

def law : Law :=
  ⟨"B19600002103", "/eli/lta/1960/21", "ANDH",
   "Anordning om, hvad der skal forstås ved krigsmateriel i lov om hemmelige patenter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19600002103
