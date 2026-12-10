import DkLaw.Basic

namespace DkLaw.D.B20250916905
open DkLaw

def law : Law :=
  ⟨"B20250916905", "/eli/retsinfo/2025/9169", "BEKH",
   "BL 1-20 Bestemmelser om ophævelse af bestemmelser om flyvning med udstyr ude af funktion Udgave 2, 21. februar 2025", "BL 1-20, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250916905
