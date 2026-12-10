import DkLaw.Basic

namespace DkLaw.D.B20260061205
open DkLaw

def law : Law :=
  ⟨"B20260061205", "/eli/lta/2026/612", "BEKH",
   "Bekendtgørelse om anvendelse af personlige værnemidler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 1", "6", 2⟩, ⟨"§ 16, stk. 1", "6", 3⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260061205
