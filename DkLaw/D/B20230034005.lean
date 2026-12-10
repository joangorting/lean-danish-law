import DkLaw.Basic

namespace DkLaw.D.B20230034005
open DkLaw

def law : Law :=
  ⟨"B20230034005", "/eli/lta/2023/340", "BEKH",
   "Bekendtgørelse om forbrugeraftaler om levering af gas", "Gasleveringsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "12", 5⟩, ⟨"§ 1, stk. 3", "12", 6⟩, ⟨"§ 2, stk. 1", "17", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 3", "11", 0⟩, ⟨"§ 6, stk. 3", "12", 4⟩, ⟨"§ 6, stk. 3", "13", 0⟩, ⟨"§ 6, stk. 3", "15", 0⟩, ⟨"§ 6, stk. 3", "2", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 1", "12", 5⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 12, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230034005
