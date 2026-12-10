import DkLaw.Basic

namespace DkLaw.D.B20070007605
open DkLaw

def law : Law :=
  ⟨"B20070007605", "/eli/lta/2007/76", "BEKH",
   "Bekendtgørelse om pædagogisk råd på institutioner, der udbyder almengymnasial uddannelse eller almen voksenuddannelse (bekendtgørelsen om pædagogisk råd)", "Bekendtgørelsen om pædagogisk råd",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070007605
