import DkLaw.Basic

namespace DkLaw.D.A20250016029
open DkLaw

def law : Law :=
  ⟨"A20250016029", "/eli/lta/2025/160", "LBKH",
   "Bekendtgørelse af lov om teknologi og innovation", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf) "12 a" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node (.node .leaf "17" ⟨"active", 8, []⟩ .leaf) "18" ⟨"repealed", 0, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"repealed", 0, []⟩ (.node (.node .leaf "4 a" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"repealed", 0, []⟩ (.node .leaf "9 a" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 13", "1", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 3", "6", 0⟩, ⟨"§ 17, stk. 5", "17", 8⟩, ⟨"§ 17, stk. 7", "17", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250016029
