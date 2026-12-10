import DkLaw.Basic

namespace DkLaw.D.B20251028105
open DkLaw

def law : Law :=
  ⟨"B20251028105", "/eli/retsinfo/2025/10281", "BEKH",
   "Straksregulering nr. 2, 2026 Om vilkår for rationsfiskeri af sild i Nordsøen 4AB inkl. Limfjorden samt i Skagerrak og Kattegat 3A", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251028105
