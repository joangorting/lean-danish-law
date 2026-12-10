import DkLaw.Basic

namespace DkLaw.D.B20240077405
open DkLaw

def law : Law :=
  ⟨"B20240077405", "/eli/lta/2024/774", "BEKH",
   "Bekendtgørelse om fastsættelse af supplerende bestemmelser for anvendelse af visse dele af Rådets forordning (EU) 2022/2577 om en ramme for fremskyndelse af udbredelsen af vedvarende energi og Rådets ", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 2", "4", 4⟩, ⟨"§ 4, stk. 3", "4", 5⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240077405
