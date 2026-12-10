import DkLaw.Basic

namespace DkLaw.D.B20250059005
open DkLaw

def law : Law :=
  ⟨"B20250059005", "/eli/lta/2025/590", "BEKH",
   "Bekendtgørelse om udledning i havet og anden bortskaffelse under havbunden af stoffer og materialer fra offshore CO2-lagringsplatforme", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "17", 4⟩, ⟨"§ 13, stk. 3", "17", 4⟩, ⟨"§ 17, stk. 4", "11", 0⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 21, stk. 1", "3", 0⟩, ⟨"§ 21, stk. 1", "7", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250059005
