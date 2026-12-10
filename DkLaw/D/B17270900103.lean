import DkLaw.Basic

namespace DkLaw.D.B17270900103
open DkLaw

def law : Law :=
  ⟨"B17270900103", "/eli/retsinfo/1727/9001", "ANDH",
   "Aabet brev, hvorved de til fattige fader- og moderløse Børns Underholdning og Optugtelse, formedelst et Veisenhuses Indrettelse i Xhavn, giorte Anstalter kundgiøres", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B17270900103
