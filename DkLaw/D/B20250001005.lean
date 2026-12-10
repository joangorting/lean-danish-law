import DkLaw.Basic

namespace DkLaw.D.B20250001005
open DkLaw

def law : Law :=
  ⟨"B20250001005", "/eli/lta/2025/10", "BEKH",
   "Bekendtgørelse om fravalg af genoplivningsforsøg ved hjertestop og fravalgsregister", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "7", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 3", "13", 0⟩, ⟨"§ 12, stk. 3", "15", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 2", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250001005
