import DkLaw.Basic

namespace DkLaw.D.B19950018105
open DkLaw

def law : Law :=
  ⟨"B19950018105", "/eli/lta/1995/181", "BEKH",
   "Bekendtgørelse om Hanstholm Vildtreservat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950018105
