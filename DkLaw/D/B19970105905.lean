import DkLaw.Basic

namespace DkLaw.D.B19970105905
open DkLaw

def law : Law :=
  ⟨"B19970105905", "/eli/lta/1997/1059", "BEKH",
   "Bekendtgørelse om forebyggende arbejde i alment byggeri", "",
   (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 7", "68", 0⟩, ⟨"§ 1, stk. 8", "5", 2⟩, ⟨"§ 3, stk. 2", "5", 2⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "68", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 7", "§ 68", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970105905
