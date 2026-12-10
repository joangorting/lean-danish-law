import DkLaw.Basic

namespace DkLaw.D.B20230056605
open DkLaw

def law : Law :=
  ⟨"B20230056605", "/eli/lta/2023/566", "BEKH",
   "Bekendtgørelse om slutbrugerrettigheder på teleområdet", "Slutbrugerbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 7, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 3", "11", 0⟩, ⟨"§ 1, stk. 3", "17", 0⟩, ⟨"§ 1, stk. 5", "16", 0⟩, ⟨"§ 1, stk. 5", "17", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "4", 2⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11", "2", 0⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "12", 3⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 4", "12", 4⟩, ⟨"§ 13, stk. 4", "12", 5⟩, ⟨"§ 13, stk. 4", "12", 6⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 3", "16", 0⟩, ⟨"§ 14, stk. 3", "17", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 17", "16", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230056605
