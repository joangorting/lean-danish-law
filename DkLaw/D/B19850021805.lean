import DkLaw.Basic

namespace DkLaw.D.B19850021805
open DkLaw

def law : Law :=
  ⟨"B19850021805", "/eli/lta/1985/218", "BEKH",
   "Bekendtgørelse om virkningstidspunkt for lov om ændring af lov om tilskud til den landøkonomiske konsulentvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850021805
