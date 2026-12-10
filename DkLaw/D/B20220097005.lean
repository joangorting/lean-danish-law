import DkLaw.Basic

namespace DkLaw.D.B20220097005
open DkLaw

def law : Law :=
  ⟨"B20220097005", "/eli/lta/2022/970", "BEKH",
   "Bekendtgørelse om erhvervsdrivende skyldneres adgang til tidlige varslingsmekanismer efter rekonstruktions- og insolvensdirektivet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220097005
