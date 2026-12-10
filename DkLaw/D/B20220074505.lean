import DkLaw.Basic

namespace DkLaw.D.B20220074505
open DkLaw

def law : Law :=
  ⟨"B20220074505", "/eli/lta/2022/745", "BEKH",
   "Bekendtgørelse om dyrkning m.v. af genetisk modificerede afgrøder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 11", "2", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "1", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "18", 1⟩, ⟨"§ 22, stk. 1", "1", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "1", 1⟩, ⟨"§ 23, stk. 1", "2", 1⟩, ⟨"§ 23, stk. 1", "6", 1⟩, ⟨"§ 23, stk. 1", "6", 3⟩, ⟨"§ 23, stk. 1", "7", 0⟩, ⟨"§ 23, stk. 1", "8", 1⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "10", 2⟩, ⟨"§ 23, stk. 1", "11", 0⟩, ⟨"§ 23, stk. 1", "13", 0⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 1", "15", 1⟩, ⟨"§ 23, stk. 1", "16", 0⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220074505
