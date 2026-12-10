import DkLaw.Basic

namespace DkLaw.D.B20260934905
open DkLaw

def law : Law :=
  ⟨"B20260934905", "/eli/retsinfo/2026/9349", "BEKH",
   "Straksregulering nr. 13 - 2026 om mulighed for år til år fleksibilitet på fartøjsniveau fra 2025 til 2026 og fra 2027 til 2026 for visse kvoter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260934905
