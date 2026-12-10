import DkLaw.Basic

namespace DkLaw.D.B20240003605
open DkLaw

def law : Law :=
  ⟨"B20240003605", "/eli/lta/2024/36", "BEKH",
   "Bekendtgørelse om brevstemmeafgivning i kriminalforsorgens fængsler og arresthuse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 7, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "14", 2⟩, ⟨"§ 3, stk. 1", "14", 3⟩, ⟨"§ 3, stk. 1", "14", 4⟩, ⟨"§ 3, stk. 1", "14", 5⟩, ⟨"§ 5, stk. 2", "14", 2⟩, ⟨"§ 5, stk. 2", "14", 3⟩, ⟨"§ 7, stk. 3", "1", 4⟩, ⟨"§ 8, stk. 3", "14", 1⟩, ⟨"§ 8, stk. 3", "14", 2⟩, ⟨"§ 8, stk. 3", "14", 3⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 14, stk. 8", "8", 0⟩, ⟨"§ 14, stk. 8", "9", 0⟩, ⟨"§ 14, stk. 8", "14", 2⟩, ⟨"§ 14, stk. 8", "14", 3⟩, ⟨"§ 14, stk. 8", "14", 7⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 7", "16", 1⟩, ⟨"§ 16, stk. 7", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240003605
