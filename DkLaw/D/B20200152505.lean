import DkLaw.Basic

namespace DkLaw.D.B20200152505
open DkLaw

def law : Law :=
  ⟨"B20200152505", "/eli/lta/2020/1525", "BEKH",
   "Bekendtgørelse om anbringelse og bestyrelse af fondes midler", "Anbringelsesbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "16", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "16", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "13", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 6", "12", 2⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 4", "12", 1⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 2", "12", 1⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 3", "208", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "142", 2⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15", "5", 0⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "6", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 1", "22", 0⟩, ⟨"§ 17, stk. 1", "1", 1⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 17, stk. 2", "20", 0⟩, ⟨"§ 17, stk. 2", "21", 0⟩, ⟨"§ 17, stk. 3", "1", 1⟩, ⟨"§ 17, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "3", 0⟩, ⟨"§ 21, stk. 1", "19", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "19", 3⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 2", "19", 3⟩, ⟨"§ 24", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 3", "§ 208", "missing_para"⟩, ⟨"§ 14, stk. 1", "§ 142", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200152505
