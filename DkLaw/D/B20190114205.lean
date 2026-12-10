import DkLaw.Basic

namespace DkLaw.D.B20190114205
open DkLaw

def law : Law :=
  ⟨"B20190114205", "/eli/lta/2019/1142", "BEKH",
   "Bekendtgørelse om regulering af forsikringsdækningsbeløb i henhold til færdselslov for Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190114205
