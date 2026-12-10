import DkLaw.Basic

namespace DkLaw.D.B20001135105
open DkLaw

def law : Law :=
  ⟨"B20001135105", "/eli/retsinfo/2000/11351", "BEKH",
   "Bekendtgørelse om Aggersborggård Vildtreservat", "Aggersborggård Reservat",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7", "54", 1⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20001135105
