import DkLaw.Basic

namespace DkLaw.D.A20250069630
open DkLaw

def law : Law :=
  ⟨"A20250069630", "/eli/lta/2025/696", "LOVH",
   "Lov om nemkonto", "Nemkontoloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf))) "18" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 5, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 4, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "8", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "16", 0⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 3", "10", 0⟩, ⟨"§ 9, stk. 3", "16", 0⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "13", 2⟩, ⟨"§ 12, stk. 1", "13", 3⟩, ⟨"§ 12, stk. 1", "9", 3⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 14", "3", 1⟩, ⟨"§ 14", "3", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "8", 0⟩, ⟨"§ 17, stk. 2", "9", 2⟩, ⟨"§ 17, stk. 2", "9", 3⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 1", "5", 1⟩, ⟨"§ 20, stk. 2", "5", 1⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 31, stk. 2", "32", 0⟩, ⟨"§ 31, stk. 7", "31", 6⟩, ⟨"§ 31, stk. 8", "31", 6⟩, ⟨"§ 31, stk. 8", "31", 7⟩, ⟨"§ 32, stk. 5", "32", 1⟩, ⟨"§ 35, stk. 2", "8", 0⟩, ⟨"§ 35, stk. 2", "17", 2⟩, ⟨"§ 35, stk. 2", "17", 1⟩, ⟨"§ 35, stk. 3", "18", 2⟩, ⟨"§ 35, stk. 3", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250069630
