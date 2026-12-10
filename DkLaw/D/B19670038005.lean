import DkLaw.Basic

namespace DkLaw.D.B19670038005
open DkLaw

def law : Law :=
  ⟨"B19670038005", "/eli/lta/1967/380", "BEKH",
   "Bekendtgørelse om statens tjenestemænds lønforskrivninger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19670038005
