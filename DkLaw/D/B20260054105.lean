import DkLaw.Basic

namespace DkLaw.D.B20260054105
open DkLaw

def law : Law :=
  ⟨"B20260054105", "/eli/lta/2026/541", "BEKH",
   "Bekendtgørelse om begrænsning af anvendelse af visse farlige stoffer i elektrisk og elektronisk udstyr i EU", "RoHS-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "12", 0⟩, ⟨"§ 4, stk. 1", "13", 0⟩, ⟨"§ 4, stk. 1", "14", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "12", 0⟩, ⟨"§ 5, stk. 2", "12", 2⟩, ⟨"§ 5, stk. 2", "14", 0⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "7", 2⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "7", 2⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 11", "12", 2⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260054105
