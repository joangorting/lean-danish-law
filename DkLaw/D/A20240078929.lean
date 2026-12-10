import DkLaw.Basic

namespace DkLaw.D.A20240078929
open DkLaw

def law : Law :=
  ⟨"A20240078929", "/eli/lta/2024/789", "LBKH",
   "Bekendtgørelse af lov om forpligtende kommunale samarbejder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "11 a" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "2", 1⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 2", "10", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "10", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "10", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 2", "2", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "2", 1⟩, ⟨"§ 11, stk. 2", "1", 2⟩, ⟨"§ 11 a, stk. 1", "2", 1⟩, ⟨"§ 11 a, stk. 1", "1", 2⟩, ⟨"§ 11 a, stk. 2", "2", 1⟩, ⟨"§ 11 a, stk. 2", "1", 2⟩, ⟨"§ 11 a, stk. 3", "11 a", 1⟩, ⟨"§ 11 a, stk. 3", "11 a", 2⟩, ⟨"§ 12", "2", 1⟩, ⟨"§ 12", "1", 2⟩, ⟨"§ 13", "2", 1⟩, ⟨"§ 13", "1", 2⟩, ⟨"§ 14", "1", 2⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240078929
