import DkLaw.Basic

namespace DkLaw.D.B20250173505
open DkLaw

def law : Law :=
  ⟨"B20250173505", "/eli/lta/2025/1735", "BEKH",
   "Bekendtgørelse om plejevederlag ved pasning af døende på Færøerne og i Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250173505
