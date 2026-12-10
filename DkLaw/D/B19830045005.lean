import DkLaw.Basic

namespace DkLaw.D.B19830045005
open DkLaw

def law : Law :=
  ⟨"B19830045005", "/eli/lta/1983/450", "BEKH",
   "Bekendtgørelse om patent på opfindelser af lægemidler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19830045005
