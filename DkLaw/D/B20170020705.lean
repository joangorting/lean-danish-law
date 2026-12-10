import DkLaw.Basic

namespace DkLaw.D.B20170020705
open DkLaw

def law : Law :=
  ⟨"B20170020705", "/eli/lta/2017/207", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om embedslægeinstitutionernes opgaver i forhold til dag- og døgninstitutioner m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170020705
