import DkLaw.Basic

namespace DkLaw.D.B20170079405
open DkLaw

def law : Law :=
  ⟨"B20170079405", "/eli/lta/2017/794", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Fødevareministeriets Klagecenters opgaver og beføjelser og bekendtgørelse om afgørelse i sager om aktindsigt efter forvaltningsloven og lov om offentli", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170079405
