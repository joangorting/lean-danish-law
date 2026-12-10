import DkLaw.Basic

namespace DkLaw.D.B20240117305
open DkLaw

def law : Law :=
  ⟨"B20240117305", "/eli/lta/2024/1173", "BEKH",
   "Bekendtgørelse om teatre og andre institutioner på scenekunstområdet med særlige opgaver", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 10, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 9, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 9, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 5⟩, ⟨"§ 1, stk. 1", "1", 6⟩, ⟨"§ 1, stk. 1", "1", 7⟩, ⟨"§ 1, stk. 1", "1", 8⟩, ⟨"§ 1, stk. 1", "1", 9⟩, ⟨"§ 1, stk. 1", "1", 10⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 4, stk. 9", "4", 7⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 1", "4", 6⟩, ⟨"§ 5, stk. 2", "4", 7⟩, ⟨"§ 6, stk. 9", "4", 1⟩, ⟨"§ 6, stk. 9", "4", 7⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 2", "6", 7⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "2", 1⟩, ⟨"§ 18", "6", 7⟩, ⟨"§ 18", "6", 8⟩, ⟨"§ 18", "6", 9⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240117305
