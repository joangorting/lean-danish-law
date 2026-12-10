import DkLaw.Basic

namespace DkLaw.D.B20180103805
open DkLaw

def law : Law :=
  ⟨"B20180103805", "/eli/lta/2018/1038", "BEKH",
   "Bekendtgørelse om afgrænsning af ID15-områder", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180103805
