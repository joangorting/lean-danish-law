import DkLaw.Basic

namespace DkLaw.D.A20240118829
open DkLaw

def law : Law :=
  ⟨"A20240118829", "/eli/lta/2024/1188", "LBKH",
   "Bekendtgørelse af lov om næring", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ (.node .leaf "1 b" ⟨"active", 2, []⟩ .leaf)) "10" ⟨"active", 2, []⟩ (.node (.node .leaf "11" ⟨"active", 1, []⟩ .leaf) "12" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"repealed", 0, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf)) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240118829
