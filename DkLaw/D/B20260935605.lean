import DkLaw.Basic

namespace DkLaw.D.B20260935605
open DkLaw

def law : Law :=
  ⟨"B20260935605", "/eli/retsinfo/2026/9356", "BEKH",
   "Straksregulering nr. 16 - 2026 Om vilkår gældende for tobisfiskeri i Nordsøen, Skagerrak og Kattegat fra den 1. april 2026", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260935605
