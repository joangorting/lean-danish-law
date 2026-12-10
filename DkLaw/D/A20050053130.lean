import DkLaw.Basic

namespace DkLaw.D.A20050053130
open DkLaw

def law : Law :=
  ⟨"A20050053130", "/eli/lta/2005/531", "LOVH",
   "Militær retsplejelov", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 3", "10", 0⟩, ⟨"§ 7, stk. 3", "90", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15, stk. 2", "20", 0⟩, ⟨"§ 15, stk. 2", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 3", "§ 90", "missing_para"⟩, ⟨"§ 15, stk. 2", "§ 20", "missing_para"⟩, ⟨"§ 15, stk. 2", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050053130
