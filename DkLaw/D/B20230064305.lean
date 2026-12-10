import DkLaw.Basic

namespace DkLaw.D.B20230064305
open DkLaw

def law : Law :=
  ⟨"B20230064305", "/eli/lta/2023/643", "BEKH",
   "Bekendtgørelse om tiltag for beskyttelse af torskebestanden i Nordsøen og Skagerrak", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 3⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "4", 4⟩, ⟨"§ 3, stk. 2", "4", 5⟩, ⟨"§ 3, stk. 2", "4", 6⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 6", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230064305
