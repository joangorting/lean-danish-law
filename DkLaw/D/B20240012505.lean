import DkLaw.Basic

namespace DkLaw.D.B20240012505
open DkLaw

def law : Law :=
  ⟨"B20240012505", "/eli/lta/2024/125", "BEKH",
   "Bekendtgørelse om forsøg med tilrettelæggelse af landbrugsuddannelsens specialer på trin 3 og 4 som deltidsuddannelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240012505
