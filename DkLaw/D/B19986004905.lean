import DkLaw.Basic

namespace DkLaw.D.B19986004905
open DkLaw

def law : Law :=
  ⟨"B19986004905", "/eli/retsinfo/1998/60049", "BEKH",
   "Bekendtgørelse om Vest Stadil Fjord Vildtreservat", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6", "54", 1⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19986004905
