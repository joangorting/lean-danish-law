import DkLaw.Basic

namespace DkLaw.D.B20250004305
open DkLaw

def law : Law :=
  ⟨"B20250004305", "/eli/lta/2025/43", "BEKH",
   "Bekendtgørelse om forebyggelse og bekæmpelse af aftalt spil", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 19, stk. 1", "14", 2⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "15", 3⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250004305
