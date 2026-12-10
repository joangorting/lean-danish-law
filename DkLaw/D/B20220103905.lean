import DkLaw.Basic

namespace DkLaw.D.B20220103905
open DkLaw

def law : Law :=
  ⟨"B20220103905", "/eli/lta/2022/1039", "BEKH",
   "Bekendtgørelse om meddelelse af opholds- og arbejdstilladelse til praktikanter og volontører", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "3", 1⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 11, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220103905
