import DkLaw.Basic

namespace DkLaw.D.B20240143905
open DkLaw

def law : Law :=
  ⟨"B20240143905", "/eli/lta/2024/1439", "BEKH",
   "Bekendtgørelse om landbaseret bingo", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 10, stk. 1", "20", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 13, stk. 2", "12", 3⟩, ⟨"§ 13, stk. 2", "12", 4⟩, ⟨"§ 13, stk. 2", "12", 5⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "3", 1⟩, ⟨"§ 20, stk. 1", "3", 3⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "16", 1⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240143905
