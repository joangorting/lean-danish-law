import DkLaw.Basic

namespace DkLaw.D.B20240092005
open DkLaw

def law : Law :=
  ⟨"B20240092005", "/eli/lta/2024/920", "BEKH",
   "Bekendtgørelse om censorordning og censorvirke", "Censorbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 3, stk. 3", "14", 2⟩, ⟨"§ 3, stk. 3", "15", 0⟩, ⟨"§ 3, stk. 3", "16", 0⟩, ⟨"§ 4, stk. 2", "18", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 4", "14", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "15", 1⟩, ⟨"§ 13, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 2", "17", 1⟩, ⟨"§ 13, stk. 2", "17", 3⟩, ⟨"§ 14, stk. 2", "19", 0⟩, ⟨"§ 15", "5", 2⟩, ⟨"§ 15", "11", 1⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 16, stk. 1", "19", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 3", "16", 0⟩, ⟨"§ 19, stk. 3", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240092005
