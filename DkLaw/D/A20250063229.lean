import DkLaw.Basic

namespace DkLaw.D.A20250063229
open DkLaw

def law : Law :=
  ⟨"A20250063229", "/eli/lta/2025/632", "LBKH",
   "Bekendtgørelse af lov om registrering af rettigheder over luftfartøjer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"repealed", 0, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "5", 0⟩, ⟨"§ 7", "16", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 13, stk. 2", "24", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 20, stk. 2", "2", 0⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 26", "22", 0⟩, ⟨"§ 26", "27", 0⟩, ⟨"§ 26", "30", 0⟩, ⟨"§ 26", "33", 0⟩, ⟨"§ 26", "35", 0⟩, ⟨"§ 27, stk. 2", "26", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 4", "24", 1⟩, ⟨"§ 28", "27", 1⟩, ⟨"§ 29, stk. 1", "27", 0⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 30, stk. 1", "27", 0⟩, ⟨"§ 31", "1", 1⟩, ⟨"§ 35, stk. 4", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250063229
