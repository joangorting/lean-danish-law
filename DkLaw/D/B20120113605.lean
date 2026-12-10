import DkLaw.Basic

namespace DkLaw.D.B20120113605
open DkLaw

def law : Law :=
  ⟨"B20120113605", "/eli/lta/2012/1136", "BEKH",
   "Bekendtgørelse om digital kommunikation af forskudsopgørelsen for 2014", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120113605
