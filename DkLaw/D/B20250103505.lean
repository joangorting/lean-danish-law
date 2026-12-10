import DkLaw.Basic

namespace DkLaw.D.B20250103505
open DkLaw

def law : Law :=
  ⟨"B20250103505", "/eli/lta/2025/1035", "BEKH",
   "Bekendtgørelse for Grønland om maksimalgrænseværdier for pesticidrester i animalske fødevarer bestemt til udførsel fra Grønland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250103505
