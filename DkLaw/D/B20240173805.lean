import DkLaw.Basic

namespace DkLaw.D.B20240173805
open DkLaw

def law : Law :=
  ⟨"B20240173805", "/eli/lta/2024/1738", "BEKH",
   "Bekendtgørelse om indregning af driftsmæssige afskrivninger, henlæggelser til nyinvesteringer og med Forsyningstilsynets tiltræden, forrentning af indskudskapital", "Afskrivningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11, stk. 4", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240173805
