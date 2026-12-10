import DkLaw.Basic

namespace DkLaw.D.B20230099705
open DkLaw

def law : Law :=
  ⟨"B20230099705", "/eli/lta/2023/997", "BEKH",
   "Bekendtgørelse om porcin reproduktions- og respirationssygdom (PRRS)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 1, stk. 3", "15", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 3", "5", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 7", "13", 0⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "13", 0⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "9", 1⟩, ⟨"§ 17, stk. 1", "9", 4⟩, ⟨"§ 17, stk. 1", "12", 2⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "8", 2⟩, ⟨"§ 18, stk. 2", "15", 0⟩, ⟨"§ 18, stk. 4", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230099705
