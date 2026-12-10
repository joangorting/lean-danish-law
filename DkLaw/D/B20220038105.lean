import DkLaw.Basic

namespace DkLaw.D.B20220038105
open DkLaw

def law : Law :=
  ⟨"B20220038105", "/eli/lta/2022/381", "BEKH",
   "Bekendtgørelse om generel og udifferentieret registrering til og med den 29. marts 2023 og opbevaring til og med den 29. marts 2024 af trafikdata", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 3", "7", 0⟩, ⟨"§ 12, stk. 4", "1", 0⟩, ⟨"§ 12, stk. 4", "4", 0⟩, ⟨"§ 12, stk. 4", "8", 0⟩, ⟨"§ 12, stk. 4", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220038105
