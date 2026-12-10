import DkLaw.Basic

namespace DkLaw.D.B20220156105
open DkLaw

def law : Law :=
  ⟨"B20220156105", "/eli/lta/2022/1561", "BEKH",
   "Bekendtgørelse for Grønland om Forsvarets bistand til politiet og etablering af midlertidige militære områder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 10, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 1, stk. 7", "1", 6⟩, ⟨"§ 1, stk. 8", "11", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 4", "7", 1⟩, ⟨"§ 5, stk. 4", "6", 0⟩, ⟨"§ 5, stk. 4", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220156105
