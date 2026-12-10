import DkLaw.Basic

namespace DkLaw.D.B20190007205
open DkLaw

def law : Law :=
  ⟨"B20190007205", "/eli/lta/2019/72", "BEKH",
   "Bekendtgørelse om regioners grænseoverskridende og internationale samarbejde samt om nedsættelse af organer til varetagelse heraf og om disse organers sammensætning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190007205
