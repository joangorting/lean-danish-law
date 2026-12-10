import DkLaw.Basic

namespace DkLaw.D.B20160108105
open DkLaw

def law : Law :=
  ⟨"B20160108105", "/eli/lta/2016/1081", "BEKH",
   "Bekendtgørelse om bevaring og kassation af papirarkivalier hos domstolene", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160108105
