import DkLaw.Basic

namespace DkLaw.D.B20020101805
open DkLaw

def law : Law :=
  ⟨"B20020101805", "/eli/lta/2002/1018", "BEKH",
   "Bekendtgørelse om ålepas, ungfiskesluser samt afgitringer i ferske vande", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 2", "6", 4⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020101805
