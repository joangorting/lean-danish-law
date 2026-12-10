import DkLaw.Basic

namespace DkLaw.D.B20200060705
open DkLaw

def law : Law :=
  ⟨"B20200060705", "/eli/lta/2020/607", "BEKH",
   "Bekendtgørelse om oplysninger i prospekter for danske UCITS", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "8", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 6", "3", 0⟩, ⟨"§ 2, stk. 6", "6", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "9", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200060705
