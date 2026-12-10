import DkLaw.Basic

namespace DkLaw.D.B20200000905
open DkLaw

def law : Law :=
  ⟨"B20200000905", "/eli/lta/2020/9", "BEKH",
   "Bekendtgørelse for Færøerne om krav til sundhedsmæssige forhold på dag- og døgninstitutioner, hvor der ikke ydes sundhedsfaglig behandling", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200000905
