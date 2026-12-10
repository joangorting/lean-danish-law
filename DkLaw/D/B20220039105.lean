import DkLaw.Basic

namespace DkLaw.D.B20220039105
open DkLaw

def law : Law :=
  ⟨"B20220039105", "/eli/lta/2022/391", "BEKH",
   "Bekendtgørelse om boligjobordningen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 11, stk. 1", "2", 3⟩, ⟨"§ 11, stk. 2", "2", 3⟩, ⟨"§ 12, stk. 1", "2", 3⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 2", "2", 3⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "2", 3⟩, ⟨"§ 13", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220039105
