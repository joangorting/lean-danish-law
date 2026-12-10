import DkLaw.Basic

namespace DkLaw.D.B20220113305
open DkLaw

def law : Law :=
  ⟨"B20220113305", "/eli/lta/2022/1133", "BEKH",
   "Bekendtgørelse om gældssanering", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 3", "9", 0⟩, ⟨"§ 6, stk. 3", "10", 0⟩, ⟨"§ 7, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 2", "6", 3⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 3", "3", 1⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 10", "3", 1⟩, ⟨"§ 10", "6", 1⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 12", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220113305
