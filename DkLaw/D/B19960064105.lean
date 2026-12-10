import DkLaw.Basic

namespace DkLaw.D.B19960064105
open DkLaw

def law : Law :=
  ⟨"B19960064105", "/eli/lta/1996/641", "BEKH",
   "Bekendtgørelse om Nissum Fjord Vildtreservat", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 9", "6", 1⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 11", "5", 1⟩, ⟨"§ 11", "5", 2⟩, ⟨"§ 11", "6", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 12, stk. 3", "9", 0⟩, ⟨"§ 13, stk. 2", "8", 3⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 2", "§ 8, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960064105
