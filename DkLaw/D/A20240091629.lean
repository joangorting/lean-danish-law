import DkLaw.Basic

namespace DkLaw.D.A20240091629
open DkLaw

def law : Law :=
  ⟨"A20240091629", "/eli/lta/2024/916", "LBKH",
   "Bekendtgørelse af lov om Arbejdsmarkedets Fond for Udstationerede", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf))) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "8 a" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "5", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 2", "2", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 5, stk. 1", "2", 6⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6", "2", 4⟩, ⟨"§ 8 a, stk. 1", "7", 0⟩, ⟨"§ 8 a, stk. 1", "3", 3⟩, ⟨"§ 8 a, stk. 1", "4", 0⟩, ⟨"§ 8 a, stk. 3", "8 a", 2⟩, ⟨"§ 8 a, stk. 4", "3", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 11, stk. 3", "5", 0⟩, ⟨"§ 14, stk. 2", "3", 1⟩, ⟨"§ 14, stk. 2", "3", 2⟩, ⟨"§ 14, stk. 2", "3", 3⟩, ⟨"§ 14, stk. 3", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240091629
