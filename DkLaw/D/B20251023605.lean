import DkLaw.Basic

namespace DkLaw.D.B20251023605
open DkLaw

def law : Law :=
  ⟨"B20251023605", "/eli/retsinfo/2025/10236", "BEKH",
   "Straksregulering nr. 42, 2025 Om ophævelse af fangstrejserationen for rødtunge ved udøvelse af fiskeri i Nordsøen i UK-zone og EU-zone og i Skagerrak og Kattegat i EU-zone", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20251023605
