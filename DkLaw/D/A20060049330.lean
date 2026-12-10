import DkLaw.Basic

namespace DkLaw.D.A20060049330
open DkLaw

def law : Law :=
  ⟨"A20060049330", "/eli/lta/2006/493", "LOVH",
   "Lov om ophævelse af lov om amtskommunal indkomstskat og ophævelse af lov om regulering af statstilskud til amtskommuner ved ændringer i den amtskommunale udskrivningsprocent", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20060049330
