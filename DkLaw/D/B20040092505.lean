import DkLaw.Basic

namespace DkLaw.D.B20040092505
open DkLaw

def law : Law :=
  ⟨"B20040092505", "/eli/lta/2004/925", "BEKH",
   "Bekendtgørelse om aflevering af offentlige papirarkivalier til Statens Arkiver", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040092505
