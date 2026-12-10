import DkLaw.Basic

namespace DkLaw.D.B20030939805
open DkLaw

def law : Law :=
  ⟨"B20030939805", "/eli/retsinfo/2003/9398", "BEKH",
   "Meddelelse om køretøjers indretning og udstyr mv. nr. 1817 Nye krav om sidestabilitet for tankkøretøjer til vejtransport af farligt gods", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030939805
