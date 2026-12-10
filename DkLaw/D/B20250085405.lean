import DkLaw.Basic

namespace DkLaw.D.B20250085405
open DkLaw

def law : Law :=
  ⟨"B20250085405", "/eli/lta/2025/854", "BEKH",
   "Bekendtgørelse om statens erstatningsordning for deltagere i praktisk erhvervsorientering m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "14", 0⟩, ⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 2", "16", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 2", "13", 0⟩, ⟨"§ 4, stk. 3", "13", 0⟩, ⟨"§ 4, stk. 4", "5", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 4, stk. 7", "5", 0⟩, ⟨"§ 4, stk. 7", "7", 0⟩, ⟨"§ 4, stk. 7", "9", 0⟩, ⟨"§ 4, stk. 7", "13", 0⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 20", "15", 0⟩, ⟨"§ 20", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250085405
