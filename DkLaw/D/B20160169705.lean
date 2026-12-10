import DkLaw.Basic

namespace DkLaw.D.B20160169705
open DkLaw

def law : Law :=
  ⟨"B20160169705", "/eli/lta/2016/1697", "BEKH",
   "Bekendtgørelse om krav til kommuneplanlægning inden for områder med særlige drikkevandsinteresser og indvindingsoplande til almene vandforsyninger uden for disse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160169705
