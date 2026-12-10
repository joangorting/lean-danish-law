import DkLaw.Basic

namespace DkLaw.D.B20230115805
open DkLaw

def law : Law :=
  ⟨"B20230115805", "/eli/lta/2023/1158", "BEKH",
   "Bekendtgørelse om COVID-19 i pelsdyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "16", 1⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "10", 2⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 1", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230115805
