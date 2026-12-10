import DkLaw.Basic

namespace DkLaw.D.B20080064805
open DkLaw

def law : Law :=
  ⟨"B20080064805", "/eli/lta/2008/648", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om myxomatose hos kaniner og bekendtgørelse om overførsel af kaniner og harer samt dele heraf mellem Fanø og den øvrige del af landet", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080064805
