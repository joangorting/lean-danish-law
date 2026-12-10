import DkLaw.Basic

namespace DkLaw.D.B20240087305
open DkLaw

def law : Law :=
  ⟨"B20240087305", "/eli/lta/2024/873", "BEKH",
   "Bekendtgørelse om tilsyns- og tilladelsesordning for dømte efter straffelovens §§ 79 a og 79 b", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 3", "5", 1⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 11, stk. 1", "79 a", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "11", 2⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 21, stk. 2", "14", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 22", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 1", "§ 79 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240087305
