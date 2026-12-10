import DkLaw.Basic

namespace DkLaw.D.B20210094205
open DkLaw

def law : Law :=
  ⟨"B20210094205", "/eli/lta/2021/942", "BEKH",
   "Bekendtgørelse om havne- og fiskeripulje", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 9, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "11", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 7", "4", 2⟩, ⟨"§ 9, stk. 7", "9", 3⟩, ⟨"§ 9, stk. 8", "10", 0⟩, ⟨"§ 9, stk. 8", "9", 9⟩, ⟨"§ 9, stk. 9", "12", 2⟩, ⟨"§ 9, stk. 9", "9", 8⟩, ⟨"§ 10", "9", 9⟩, ⟨"§ 10", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210094205
