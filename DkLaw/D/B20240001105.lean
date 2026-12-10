import DkLaw.Basic

namespace DkLaw.D.B20240001105
open DkLaw

def law : Law :=
  ⟨"B20240001105", "/eli/lta/2024/11", "BEKH",
   "Bekendtgørelse om gebyrer for kliniske forsøg med lægemidler i henhold til forordningen om kliniske forsøg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240001105
