import DkLaw.Basic

namespace DkLaw.D.A20250140029
open DkLaw

def law : Law :=
  ⟨"A20250140029", "/eli/lta/2025/1400", "LBKH",
   "Bekendtgørelse af lov om erstatning fra staten til ofre for forbrydelser", "Offererstatningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "10 a" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "11 a" ⟨"active", 3, []⟩ .leaf) "11 b" ⟨"active", 1, []⟩ (.node .leaf "11 c" ⟨"active", 2, []⟩ .leaf))) "12" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "14 a" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf))) "6 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6 b" ⟨"active", 4, []⟩ .leaf) "6 c" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)) "8" ⟨"active", 1, []⟩ (.node (.node .leaf "9" ⟨"active", 3, []⟩ .leaf) "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 6 a, stk. 1", "6 b", 0⟩, ⟨"§ 6 a, stk. 1", "6 c", 0⟩, ⟨"§ 6 b, stk. 3", "1", 2⟩, ⟨"§ 6 b, stk. 3", "3", 0⟩, ⟨"§ 6 b, stk. 4", "11 a", 0⟩, ⟨"§ 6 c, stk. 3", "11 a", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "13", 0⟩, ⟨"§ 9, stk. 3", "3", 1⟩, ⟨"§ 9, stk. 3", "3", 2⟩, ⟨"§ 9, stk. 3", "3", 3⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9 a", "3", 0⟩, ⟨"§ 9 a", "4", 0⟩, ⟨"§ 11 a, stk. 1", "6 a", 2⟩, ⟨"§ 11 a, stk. 1", "7", 0⟩, ⟨"§ 11 a, stk. 1", "10", 0⟩, ⟨"§ 11 b", "11 a", 1⟩, ⟨"§ 11 c, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 1", "3", 3⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 12, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 1", "6 b", 0⟩, ⟨"§ 17, stk. 1", "6 c", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250140029
