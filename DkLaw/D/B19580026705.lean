import DkLaw.Basic

namespace DkLaw.D.B19580026705
open DkLaw

def law : Law :=
  ⟨"B19580026705", "/eli/lta/1958/267", "BEKH",
   "Bekendtgørelse om politiets tilsyn med forlystelsesapparater", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19580026705
