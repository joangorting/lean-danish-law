import DkLaw.Basic

namespace DkLaw.D.B20030979605
open DkLaw

def law : Law :=
  ⟨"B20030979605", "/eli/retsinfo/2003/9796", "BEKH",
   "Meddelelse om køretøjers indretning og udstyr mv. nr. 1825 Standardtypegodkendelse efter anmeldelse af påhængsredskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030979605
