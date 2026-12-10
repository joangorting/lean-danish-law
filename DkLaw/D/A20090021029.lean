import DkLaw.Basic

namespace DkLaw.D.A20090021029
open DkLaw

def law : Law :=
  ⟨"A20090021029", "/eli/lta/2009/210", "LBKH",
   "Bekendtgørelse af lov om opfindelser ved offentlige forskningsinstitutioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14 a" ⟨"active", 1, []⟩ .leaf) "14 b" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "6", 0⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 2", "14", 0⟩, ⟨"§ 2", "14 b", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "8", 0⟩, ⟨"§ 11, stk. 4", "7", 0⟩, ⟨"§ 11, stk. 4", "12", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 6", "8", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 2", "8", 0⟩, ⟨"§ 14 a", "8", 0⟩, ⟨"§ 14 a", "1", 0⟩, ⟨"§ 14 a", "6", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 1", "14 b", 0⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 16, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "14 a", 1⟩, ⟨"§ 16, stk. 2", "12", 2⟩, ⟨"§ 16, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20090021029
