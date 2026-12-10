import DkLaw.Basic

namespace DkLaw.D.B20220056105
open DkLaw

def law : Law :=
  ⟨"B20220056105", "/eli/lta/2022/561", "BEKH",
   "Bekendtgørelse om reglerne i lov om landbrugsejendomme", "Regelbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 6", "11", 1⟩, ⟨"§ 8, stk. 7", "11", 3⟩, ⟨"§ 9, stk. 3", "8", 4⟩, ⟨"§ 9, stk. 3", "8", 5⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 12", "11", 3⟩, ⟨"§ 15", "17", 0⟩, ⟨"§ 15", "18", 0⟩, ⟨"§ 16, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 17, stk. 2", "3", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 20", "4", 0⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "7", 0⟩, ⟨"§ 23, stk. 1", "8", 8⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 1", "16", 5⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220056105
