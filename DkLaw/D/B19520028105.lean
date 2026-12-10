import DkLaw.Basic

namespace DkLaw.D.B19520028105
open DkLaw

def law : Law :=
  ⟨"B19520028105", "/eli/lta/1952/281", "BEKH",
   "Bekendtgørelse om fredning af bøgebevoksning i Silkeborg Vesterskov.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19520028105
