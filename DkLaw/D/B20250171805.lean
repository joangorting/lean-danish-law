import DkLaw.Basic

namespace DkLaw.D.B20250171805
open DkLaw

def law : Law :=
  ⟨"B20250171805", "/eli/lta/2025/1718", "BEKH",
   "Bekendtgørelse om tilskud til omkostninger forbundet med udarbejdelse af ansøgning om tilskud til EU’s innovationsfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "7", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 2", "6", 2⟩, ⟨"§ 9, stk. 2", "9", 4⟩, ⟨"§ 9, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 2", "10", 3⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 19", "6", 0⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "6", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 3", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250171805
