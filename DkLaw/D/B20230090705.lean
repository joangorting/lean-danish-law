import DkLaw.Basic

namespace DkLaw.D.B20230090705
open DkLaw

def law : Law :=
  ⟨"B20230090705", "/eli/lta/2023/907", "BEKH",
   "Bekendtgørelse for Færøerne om beregning af straffetiden m.v. (strafberegningsbekendtgørelsen)", "Strafberegningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "24", 1⟩, ⟨"§ 4, stk. 2", "24", 2⟩, ⟨"§ 5, stk. 5", "11", 0⟩, ⟨"§ 5, stk. 5", "16", 0⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 3", "11", 1⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 12, stk. 5", "2", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 18, stk. 1", "1", 4⟩, ⟨"§ 18, stk. 2", "16", 0⟩, ⟨"§ 20, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 3", "18", 2⟩, ⟨"§ 20, stk. 4", "79 e", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "15", 2⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 21, stk. 1", "8", 2⟩, ⟨"§ 21, stk. 1", "20", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "20", 3⟩, ⟨"§ 21, stk. 4", "18", 2⟩, ⟨"§ 22", "1", 5⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 4", "§ 79 e", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230090705
