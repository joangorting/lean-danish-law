import DkLaw.Basic

namespace DkLaw.D.B20030928105
open DkLaw

def law : Law :=
  ⟨"B20030928105", "/eli/retsinfo/2003/9281", "BEKH",
   "Meddelelse om køretøjers indretning og udstyr mv. nr. 1815 Anmeldt EF-typegodkendelse af knallerter og motorcykler mv.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030928105
