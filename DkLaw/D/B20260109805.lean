import DkLaw.Basic

namespace DkLaw.D.B20260109805
open DkLaw

def law : Law :=
  ⟨"B20260109805", "/eli/lta/2026/1098", "BEKH",
   "Bekendtgørelse om persondatasikkerhed i forbindelse med udbud af offentlige elektroniske kommunikationstjenester og nummeruafhængige interpersonelle kommunikationstjenester", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "7", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "8", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "2", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 6", "10", 1⟩, ⟨"§ 10, stk. 6", "10", 2⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 1⟩, ⟨"§ 10, stk. 7", "10", 2⟩, ⟨"§ 10, stk. 7", "10", 3⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 10, stk. 7", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "12", 1⟩, ⟨"§ 14", "13", 1⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "5", 2⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 1", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260109805
