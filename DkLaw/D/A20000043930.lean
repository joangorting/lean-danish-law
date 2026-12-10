import DkLaw.Basic

namespace DkLaw.D.A20000043930
open DkLaw

def law : Law :=
  ⟨"A20000043930", "/eli/lta/2000/439", "LOVH",
   "Lov for Grønland om ansvarsforholdene på medieområdet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20000043930
