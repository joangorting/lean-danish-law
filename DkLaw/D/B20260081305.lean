import DkLaw.Basic

namespace DkLaw.D.B20260081305
open DkLaw

def law : Law :=
  ⟨"B20260081305", "/eli/lta/2026/813", "BEKH",
   "Bekendtgørelse om psykologbehandling i praksissektoren for særligt udsatte persongrupper", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 8, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 2, stk. 5", "1", 0⟩, ⟨"§ 2, stk. 6", "1", 0⟩, ⟨"§ 2, stk. 7", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 6⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 4", "1", 0⟩, ⟨"§ 8, stk. 5", "1", 0⟩, ⟨"§ 8, stk. 6", "4", 0⟩, ⟨"§ 8, stk. 6", "5", 0⟩, ⟨"§ 8, stk. 6", "6", 0⟩, ⟨"§ 8, stk. 6", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260081305
