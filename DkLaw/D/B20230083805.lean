import DkLaw.Basic

namespace DkLaw.D.B20230083805
open DkLaw

def law : Law :=
  ⟨"B20230083805", "/eli/lta/2023/838", "BEKH",
   "Bekendtgørelse om reklame m.v. for produkter uden et medicinsk formål", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10, stk. 1", "13", 0⟩, ⟨"§ 10, stk. 1", "14", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "7", 1⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "5", 2⟩, ⟨"§ 15, stk. 1", "5", 3⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "7", 2⟩, ⟨"§ 15, stk. 1", "8", 1⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 2⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 17", "10", 1⟩, ⟨"§ 17", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230083805
