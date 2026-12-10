import DkLaw.Basic

namespace DkLaw.D.B19500052305
open DkLaw

def law : Law :=
  ⟨"B19500052305", "/eli/lta/1950/523", "BEKH",
   "Bekendtgørelse om gennemførelsen af kapitel II i lov nr. 504 af 20. december 1950 om ordning af visse indfødsretlige forhold.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19500052305
