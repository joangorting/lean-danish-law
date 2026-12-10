import DkLaw.Basic

namespace DkLaw.D.B19250020705
open DkLaw

def law : Law :=
  ⟨"B19250020705", "/eli/lta/1925/207", "BEKH",
   "Bekendtgørelse om Fredning af et areal af Salten Bakker.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19250020705
