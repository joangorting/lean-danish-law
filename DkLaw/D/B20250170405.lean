import DkLaw.Basic

namespace DkLaw.D.B20250170405
open DkLaw

def law : Law :=
  ⟨"B20250170405", "/eli/lta/2025/1704", "BEKH",
   "Bekendtgørelse om budget- og regnskabsvæsen, revision m.v. for det forberedende regionsråd for Region Østdanmark", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 3", "5", 3⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 5", "6", 7⟩, ⟨"§ 6, stk. 6", "1", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 5", "§ 6, stk. 7", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250170405
