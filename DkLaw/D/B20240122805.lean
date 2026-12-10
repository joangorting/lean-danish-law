import DkLaw.Basic

namespace DkLaw.D.B20240122805
open DkLaw

def law : Law :=
  ⟨"B20240122805", "/eli/lta/2024/1228", "BEKH",
   "Bekendtgørelse om visse flytninger af heste til og fra hestearrangementer i grænsenære områder i Tyskland og Danmark", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "7", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240122805
