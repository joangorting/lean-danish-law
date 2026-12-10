import DkLaw.Basic

namespace DkLaw.D.B20240054005
open DkLaw

def law : Law :=
  ⟨"B20240054005", "/eli/lta/2024/540", "BEKH",
   "Bekendtgørelse om opkrævning af gebyr i forbindelse med anmodning om eksportgodtgørelse for brugte motorkøretøjer", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240054005
