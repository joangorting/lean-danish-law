import DkLaw.Basic

namespace DkLaw.D.B20250130805
open DkLaw

def law : Law :=
  ⟨"B20250130805", "/eli/lta/2025/1308", "BEKH",
   "Bekendtgørelse om en energipark ved Brønderslev i Brønderslev Kommune", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 5", "3", 5⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250130805
