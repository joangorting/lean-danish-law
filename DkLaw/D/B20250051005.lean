import DkLaw.Basic

namespace DkLaw.D.B20250051005
open DkLaw

def law : Law :=
  ⟨"B20250051005", "/eli/lta/2025/510", "BEKH",
   "Bekendtgørelse om en energipark ved Eggebæk Plantage i Aabenraa Kommune", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250051005
