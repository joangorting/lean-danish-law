import DkLaw.Basic

namespace DkLaw.D.B20170036505
open DkLaw

def law : Law :=
  ⟨"B20170036505", "/eli/lta/2017/365", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indelukning af fjerkræ og andre fugle i fangenskab i forbindelse med forebyggende foranstaltninger mod aviær influenza og bekendtgørelse om forebyggend", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170036505
