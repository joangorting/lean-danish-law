import DkLaw.Basic

namespace DkLaw.D.B20240081505
open DkLaw

def law : Law :=
  ⟨"B20240081505", "/eli/lta/2024/815", "BEKH",
   "Bekendtgørelse om udleveringsbestemmelser for håndkøbslægemidler til mennesker og dyr", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 10, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2, stk. 9", "2", 8⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 4", "4", 0⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 3, stk. 6", "4", 0⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 7", "4", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240081505
