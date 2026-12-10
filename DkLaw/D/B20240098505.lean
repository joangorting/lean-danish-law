import DkLaw.Basic

namespace DkLaw.D.B20240098505
open DkLaw

def law : Law :=
  ⟨"B20240098505", "/eli/lta/2024/985", "BEKH",
   "Bekendtgørelse om Familieretshusets behandling af sager om faderskab og medmoderskab", "Faderskabs- og medmoderskabsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 1", "14", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 1", "20", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 9, stk. 1", "20", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 2", "4", 2⟩, ⟨"§ 10, stk. 2", "20", 0⟩, ⟨"§ 12, stk. 1", "20", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 18, stk. 1", "27", 2⟩, ⟨"§ 18, stk. 1", "27 a", 3⟩, ⟨"§ 18, stk. 1", "27 a", 4⟩, ⟨"§ 18, stk. 2", "20", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 3", "12", 0⟩, ⟨"§ 22, stk. 4", "13", 0⟩, ⟨"§ 22, stk. 4", "27", 2⟩, ⟨"§ 22, stk. 4", "27 a", 3⟩, ⟨"§ 22, stk. 4", "27 a", 4⟩, ⟨"§ 22, stk. 4", "27 b", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 14, stk. 2", "stk_out_of_range"⟩, ⟨"§ 18, stk. 1", "§ 27", "missing_para"⟩, ⟨"§ 18, stk. 1", "§ 27 a", "missing_para"⟩, ⟨"§ 18, stk. 1", "§ 27 a", "missing_para"⟩, ⟨"§ 22, stk. 4", "§ 27", "missing_para"⟩, ⟨"§ 22, stk. 4", "§ 27 a", "missing_para"⟩, ⟨"§ 22, stk. 4", "§ 27 a", "missing_para"⟩, ⟨"§ 22, stk. 4", "§ 27 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240098505
