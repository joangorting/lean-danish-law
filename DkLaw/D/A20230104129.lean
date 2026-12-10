import DkLaw.Basic

namespace DkLaw.D.A20230104129
open DkLaw

def law : Law :=
  ⟨"A20230104129", "/eli/lta/2023/1041", "LBKH",
   "Bekendtgørelse af lov om drift af landbrugsjorder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "16 a" ⟨"active", 2, []⟩ (.node (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf) "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 2", "11", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230104129
