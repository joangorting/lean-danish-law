import DkLaw.Basic

namespace DkLaw.D.B20260063805
open DkLaw

def law : Law :=
  ⟨"B20260063805", "/eli/lta/2026/638", "BEKH",
   "Bekendtgørelse om gasselskabernes fakturering og specificering af omkostninger over for modtagere af transport- og energiydelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 7, stk. 1", "1", 4⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "1", 4⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260063805
