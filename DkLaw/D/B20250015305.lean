import DkLaw.Basic

namespace DkLaw.D.B20250015305
open DkLaw

def law : Law :=
  ⟨"B20250015305", "/eli/lta/2025/153", "BEKH",
   "Bekendtgørelse om gennemførelse af forsøg efter arbejdsskadesikringsloven med delegation af afgørelseskompetence til udvalgte forsikringsselskaber for så vidt angår afgørelse om anerkendelsesspørgsmål", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 1⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "14", 0⟩, ⟨"§ 6, stk. 2", "16", 0⟩, ⟨"§ 6, stk. 2", "18", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "18", 2⟩, ⟨"§ 7, stk. 1", "18", 3⟩, ⟨"§ 7, stk. 1", "19", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "14", 1⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 2", "14", 0⟩, ⟨"§ 14, stk. 3", "15", 0⟩, ⟨"§ 14, stk. 4", "15", 0⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 14, stk. 6", "14", 2⟩, ⟨"§ 14, stk. 7", "14", 2⟩, ⟨"§ 14, stk. 8", "14", 1⟩, ⟨"§ 14, stk. 8", "14", 2⟩, ⟨"§ 15, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "10", 1⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 3", "14", 3⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250015305
