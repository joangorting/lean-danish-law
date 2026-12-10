import DkLaw.Basic

namespace DkLaw.D.B20220101505
open DkLaw

def law : Law :=
  ⟨"B20220101505", "/eli/lta/2022/1015", "BEKH",
   "Bekendtgørelse om udsættelse med fuldbyrdelse af fængselsstraf og den administrative behandling af sager om benådning (udsættelses- og benådningsbekendtgørelsen)", "Udsættelses- og benådningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "10", 2⟩, ⟨"§ 3, stk. 1", "10", 5⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "10", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "10", 1⟩, ⟨"§ 5, stk. 3", "266", 0⟩, ⟨"§ 5, stk. 3", "266 a", 0⟩, ⟨"§ 5, stk. 3", "288", 0⟩, ⟨"§ 6", "15", 0⟩, ⟨"§ 7, stk. 1", "16", 0⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 3", "§ 266", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 266 a", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 288", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220101505
