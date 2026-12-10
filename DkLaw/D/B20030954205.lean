import DkLaw.Basic

namespace DkLaw.D.B20030954205
open DkLaw

def law : Law :=
  ⟨"B20030954205", "/eli/retsinfo/2003/9542", "BEKH",
   "Meddelelse om køretøjers indretning og udstyr mv. nr. 1823 AL-KO AKS 1300 / 2000 / 2002 / 2004 / 3004 kuglekobling med stabiliseringsanordning.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030954205
