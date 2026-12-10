import DkLaw.Basic

namespace DkLaw.D.A20250175830
open DkLaw

def law : Law :=
  ⟨"A20250175830", "/eli/lta/2025/1758", "LOVH",
   "Lov om Digital Sundhed Danmark", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 7, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 3, []⟩ (.node .leaf "34" ⟨"active", 3, []⟩ .leaf))) "35" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10", "1", 3⟩, ⟨"§ 11", "1", 3⟩, ⟨"§ 11", "20", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "19", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 15, stk. 2", "1", 3⟩, ⟨"§ 16, stk. 1", "1", 3⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "25", 0⟩, ⟨"§ 17, stk. 1", "22", 2⟩, ⟨"§ 17, stk. 1", "1", 3⟩, ⟨"§ 17, stk. 2", "1", 3⟩, ⟨"§ 17, stk. 2", "25", 0⟩, ⟨"§ 19, stk. 1", "1", 3⟩, ⟨"§ 19, stk. 2", "1", 3⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "1", 3⟩, ⟨"§ 20", "10", 0⟩, ⟨"§ 20", "11", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 2", "1", 3⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "1", 3⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 25, stk. 1", "17", 1⟩, ⟨"§ 25, stk. 1", "22", 2⟩, ⟨"§ 25, stk. 1", "17", 2⟩, ⟨"§ 25, stk. 2", "1", 3⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 3", "1", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 31", "29", 0⟩, ⟨"§ 32", "29", 0⟩, ⟨"§ 33, stk. 1", "29", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 2", "29", 0⟩, ⟨"§ 33, stk. 2", "32", 0⟩, ⟨"§ 33, stk. 3", "29", 0⟩, ⟨"§ 33, stk. 3", "32", 0⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 33, stk. 3", "33", 2⟩, ⟨"§ 35, stk. 4", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250175830
