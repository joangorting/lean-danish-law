import DkLaw.Basic

namespace DkLaw.D.B20070016905
open DkLaw

def law : Law :=
  ⟨"B20070016905", "/eli/lta/2007/169", "BEKH",
   "Bekendtgørelse om Sydfynske Ø-hav Vildtreservat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070016905
