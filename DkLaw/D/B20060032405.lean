import DkLaw.Basic

namespace DkLaw.D.B20060032405
open DkLaw

def law : Law :=
  ⟨"B20060032405", "/eli/lta/2006/324", "BEKH",
   "Bekendtgørelse om brug af sikkerhedsseler m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "80", 3⟩, ⟨"§ 7, stk. 1", "80 a", 5⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 80", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 80 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060032405
