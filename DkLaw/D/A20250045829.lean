import DkLaw.Basic

namespace DkLaw.D.A20250045829
open DkLaw

def law : Law :=
  ⟨"A20250045829", "/eli/lta/2025/458", "LBKH",
   "Bekendtgørelse af lov om ligebehandling af mænd og kvinder i forbindelse med forsikring, pension og lignende finansielle ydelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "18 a" ⟨"active", 1, []⟩ (.node (.node .leaf "18 b" ⟨"active", 1, []⟩ .leaf) "18 c" ⟨"active", 2, []⟩ .leaf))) "18 d" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 4, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "3 a" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 0⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 2", "14", 0⟩, ⟨"§ 4, stk. 3", "1", 4⟩, ⟨"§ 7", "8", 5⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "3", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 19, stk. 1", "18 b", 0⟩, ⟨"§ 20, stk. 3", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250045829
