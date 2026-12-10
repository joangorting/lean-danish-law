import DkLaw.Basic

namespace DkLaw.D.B20250100905
open DkLaw

def law : Law :=
  ⟨"B20250100905", "/eli/lta/2025/1009", "BEKH",
   "Bekendtgørelse om filialer af kreditinstitutter, der er meddelt tilladelse i et land udenfor Den Europæiske Union, som Unionen ikke har indgået aftale med på det finansielle område", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 1⟩, ⟨"§ 2", "3", 2⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 1", "14", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 9", "12", 1⟩, ⟨"§ 9", "13", 1⟩, ⟨"§ 11, stk. 6", "10", 0⟩, ⟨"§ 11, stk. 6", "11", 0⟩, ⟨"§ 15, stk. 3", "12", 0⟩, ⟨"§ 15, stk. 3", "13", 0⟩, ⟨"§ 15, stk. 3", "9", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 17", "9", 1⟩, ⟨"§ 17", "15", 1⟩, ⟨"§ 17", "15", 3⟩, ⟨"§ 17", "15", 4⟩, ⟨"§ 17", "15", 5⟩, ⟨"§ 17", "15", 6⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 1", "18", 2⟩, ⟨"§ 21, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250100905
