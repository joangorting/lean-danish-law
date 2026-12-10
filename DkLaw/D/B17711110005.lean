import DkLaw.Basic

namespace DkLaw.D.B17711110005
open DkLaw

def law : Law :=
  ⟨"B17711110005", "/eli/retsinfo/1771/11100", "BEKH",
   "Instruction, hvorefter alle Vedkommende sig i Høieste-Ret skal skikke og forholde.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B17711110005
