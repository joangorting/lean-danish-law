import DkLaw.Basic

namespace DkLaw.D.A20250043130
open DkLaw

def law : Law :=
  ⟨"A20250043130", "/eli/lta/2025/431", "LOVH",
   "Lov om supplerende bestemmelser til forordning om fastlæggelse af en ramme for fastsættelse af krav til miljøvenligt design for bæredygtige produkter m.v. og til forordning om markedsovervågning og pr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "9", 5⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 4", "11", 1⟩, ⟨"§ 9, stk. 4", "12", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "12", 1⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16", "15", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 3", "9", 5⟩, ⟨"§ 19, stk. 3", "2", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "4", 1⟩, ⟨"§ 19, stk. 4", "4", 2⟩, ⟨"§ 19, stk. 4", "6", 4⟩, ⟨"§ 19, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 2", "4", 1⟩, ⟨"§ 20, stk. 2", "4", 2⟩, ⟨"§ 20, stk. 3", "11", 0⟩, ⟨"§ 20, stk. 3", "14", 0⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 1", "11", 1⟩, ⟨"§ 21, stk. 1", "12", 1⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250043130
