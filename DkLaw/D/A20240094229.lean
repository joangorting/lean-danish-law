import DkLaw.Basic

namespace DkLaw.D.A20240094229
open DkLaw

def law : Law :=
  ⟨"A20240094229", "/eli/lta/2024/942", "LBKH",
   "Bekendtgørelse af lov om ligebehandling af mænd og kvinder med hensyn til beskæftigelse m.v.", "Ligebehandlingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ (.node .leaf "10" ⟨"repealed", 0, []⟩ .leaf)) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ (.node .leaf "16 a" ⟨"active", 1, []⟩ .leaf)) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "7 a" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node (.node .leaf "8 a" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 9", "8 a", 2⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 2", "2", 0⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "4", 2⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16 a", "2", 0⟩, ⟨"§ 16 a", "5", 0⟩, ⟨"§ 16 a", "9", 0⟩, ⟨"§ 16 a", "15", 1⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240094229
