import DkLaw.Basic

namespace DkLaw.D.B20210099805
open DkLaw

def law : Law :=
  ⟨"B20210099805", "/eli/lta/2021/998", "BEKH",
   "Bekendtgørelse om registrering af dyrlæger og om adgang til oplysninger i Dyrlægeregistret", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 6", "2", 4⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "9", 3⟩, ⟨"§ 9, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210099805
