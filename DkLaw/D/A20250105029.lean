import DkLaw.Basic

namespace DkLaw.D.A20250105029
open DkLaw

def law : Law :=
  ⟨"A20250105029", "/eli/lta/2025/1050", "LBKH",
   "Bekendtgørelse af lov om afgift efter brændstofforbrug m.v. for visse person- og varebiler (brændstofforbrugsafgiftsloven)", "Brændstofforbrugsafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"repealed", 0, []⟩ .leaf)) "14" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "15 a" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 13, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ .leaf) "3 b" ⟨"active", 2, []⟩ (.node (.node .leaf "3 c" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 3, stk. 10", "3", 2⟩, ⟨"§ 3, stk. 11", "3", 1⟩, ⟨"§ 3, stk. 12", "3", 1⟩, ⟨"§ 3, stk. 13", "3", 1⟩, ⟨"§ 3 a", "1", 1⟩, ⟨"§ 3 b, stk. 1", "1", 1⟩, ⟨"§ 3 b, stk. 2", "3 b", 1⟩, ⟨"§ 3 c, stk. 1", "2", 0⟩, ⟨"§ 3 c, stk. 1", "4", 0⟩, ⟨"§ 3 c, stk. 2", "3", 9⟩, ⟨"§ 3 c, stk. 3", "3 c", 1⟩, ⟨"§ 3 c, stk. 4", "3 c", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "3 c", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3 c", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "3 a", 0⟩, ⟨"§ 7, stk. 4", "3 b", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 2", "4", 3⟩, ⟨"§ 15, stk. 2", "9", 1⟩, ⟨"§ 15 a, stk. 1", "15", 0⟩, ⟨"§ 15 a, stk. 2", "15 a", 1⟩, ⟨"§ 16, stk. 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250105029
