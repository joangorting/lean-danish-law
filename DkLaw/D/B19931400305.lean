import DkLaw.Basic

namespace DkLaw.D.B19931400305
open DkLaw

def law : Law :=
  ⟨"B19931400305", "/eli/retsinfo/1993/14003", "BEKH",
   "Bekendtgørelse om Livø Bredning Vildtreservat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931400305
