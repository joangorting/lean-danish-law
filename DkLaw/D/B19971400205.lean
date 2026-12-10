import DkLaw.Basic

namespace DkLaw.D.B19971400205
open DkLaw

def law : Law :=
  ⟨"B19971400205", "/eli/lta/1997/14002", "BEKH",
   "Bekendtgørelse om Selsø Sø Vildtreservat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19971400205
