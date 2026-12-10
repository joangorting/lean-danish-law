import DkLaw.Basic

namespace DkLaw.D.B20110048305
open DkLaw

def law : Law :=
  ⟨"B20110048305", "/eli/lta/2011/483", "BEKH",
   "Bekendtgørelse om aflønning og befordringsudgifter m.v. i beskyttet beskæftigelse, særligt tilrettelagte beskæftigelsesforløb og aktivitets- og samværstilbud", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110048305
