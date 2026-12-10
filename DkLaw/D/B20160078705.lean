import DkLaw.Basic

namespace DkLaw.D.B20160078705
open DkLaw

def law : Law :=
  ⟨"B20160078705", "/eli/lta/2016/787", "BEKH",
   "Bekendtgørelse for Grønland om centralmyndigheden for internationale konventioner om forældreansvar", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160078705
