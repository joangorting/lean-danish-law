import DkLaw.Basic

namespace DkLaw.D.B20160148405
open DkLaw

def law : Law :=
  ⟨"B20160148405", "/eli/lta/2016/1484", "BEKH",
   "Bekendtgørelse om krav til sundhedsmæssige forhold på dag- og døgninstitutioner, hvor der ikke ydes sundhedsfaglig behandling", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160148405
