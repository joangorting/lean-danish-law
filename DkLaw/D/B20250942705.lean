import DkLaw.Basic

namespace DkLaw.D.B20250942705
open DkLaw

def law : Law :=
  ⟨"B20250942705", "/eli/retsinfo/2025/9427", "BEKH",
   "BL 1-23 Bestemmelser om nationalitets- og registreringsmærker m.m. for luftfartøjer Udgave 2, 5. maj 2025", "BL 1-23, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250942705
