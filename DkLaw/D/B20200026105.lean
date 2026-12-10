import DkLaw.Basic

namespace DkLaw.D.B20200026105
open DkLaw

def law : Law :=
  ⟨"B20200026105", "/eli/lta/2020/261", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser til Søfartsstyrelsen og om klageadgang m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "482", 0⟩, ⟨"§ 3", "14", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 2", "154", 1⟩, ⟨"§ 11, stk. 2", "170", 4⟩, ⟨"§ 11, stk. 2", "187", 0⟩, ⟨"§ 11, stk. 2", "199", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 12, stk. 2", "14", 0⟩, ⟨"§ 12, stk. 2", "24", 4⟩, ⟨"§ 12, stk. 2", "24", 5⟩, ⟨"§ 12, stk. 2", "27", 1⟩, ⟨"§ 12, stk. 2", "32", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 482", "missing_para"⟩, ⟨"§ 3", "§ 14", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 154", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 170", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 187", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 199", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 14", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 24", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 24", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 27", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 32", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200026105
