import DkLaw.Basic

namespace DkLaw.D.A19870000130
open DkLaw

def law : Law :=
  ⟨"A19870000130", "/eli/ltb/1987/1", "LOVH",
   "Lov om indfødsrets meddelelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19870000130
