import DkLaw.Basic

namespace DkLaw.D.B19976040805
open DkLaw

def law : Law :=
  ⟨"B19976040805", "/eli/retsinfo/1997/60408", "BEKH",
   "Bekendtgørelse om Tårs Vig Vildtreservat", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 10", "3", 1⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13", "54", 1⟩, ⟨"§ 13", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19976040805
