import DkLaw.Basic

namespace DkLaw.D.A20120054730
open DkLaw

def law : Law :=
  ⟨"A20120054730", "/eli/lta/2012/547", "LOVH",
   "Budgetlov", "Budgetloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 17", "13", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "40", 0⟩, ⟨"§ 20, stk. 2", "2", 0⟩, ⟨"§ 20, stk. 2", "4", 0⟩, ⟨"§ 20, stk. 3", "5", 0⟩, ⟨"§ 20, stk. 3", "14", 0⟩, ⟨"§ 20, stk. 3", "16", 0⟩, ⟨"§ 20, stk. 3", "18", 0⟩, ⟨"§ 20, stk. 3", "19", 0⟩, ⟨"§ 20, stk. 4", "15", 0⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 40", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120054730
