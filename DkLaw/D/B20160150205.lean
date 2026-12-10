import DkLaw.Basic

namespace DkLaw.D.B20160150205
open DkLaw

def law : Law :=
  ⟨"B20160150205", "/eli/lta/2016/1502", "BEKH",
   "Bekendtgørelse om tivolitog", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 2", "3", 3⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160150205
