import DkLaw.Basic

namespace DkLaw.D.B20230145205
open DkLaw

def law : Law :=
  ⟨"B20230145205", "/eli/lta/2023/1452", "BEKH",
   "Bekendtgørelse om indbetaling af ATP-bidrag for modtagere af førtidspension, seniorpension og tidlig pension", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 6", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230145205
