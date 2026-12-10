import DkLaw.Basic

namespace DkLaw.D.B19971400305
open DkLaw

def law : Law :=
  ⟨"B19971400305", "/eli/lta/1997/14003", "BEKH",
   "Bekendtgørelse om Dybsø Fjord Vildtreservat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19971400305
