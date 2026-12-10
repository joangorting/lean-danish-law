import DkLaw.Basic

namespace DkLaw.D.B20230145105
open DkLaw

def law : Law :=
  ⟨"B20230145105", "/eli/lta/2023/1451", "BEKH",
   "Bekendtgørelse om indbetaling af ATP-bidrag for medlemmer af a-kasser m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 4⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 2⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 12, stk. 3", "3", 6⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230145105
