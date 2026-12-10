import DkLaw.Basic

namespace DkLaw.D.B20030977305
open DkLaw

def law : Law :=
  ⟨"B20030977305", "/eli/retsinfo/2003/9773", "BEKH",
   "Meddelelse om køretøjers indretning og udstyr mv. nr. 1824 Typegodkendelse efter anmeldelse af påhængs-/sættevogn O3 og O4", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030977305
