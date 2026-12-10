import DkLaw.Basic

namespace DkLaw.D.A20250070030
open DkLaw

def law : Law :=
  ⟨"A20250070030", "/eli/lta/2025/700", "LOVH",
   "Lov om forsyning med teknisk vand", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 10, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "15", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 7", "7", 2⟩, ⟨"§ 8, stk. 7", "35", 5⟩, ⟨"§ 8, stk. 7", "8", 5⟩, ⟨"§ 8, stk. 8", "8", 7⟩, ⟨"§ 8, stk. 8", "8", 1⟩, ⟨"§ 8, stk. 8", "8", 5⟩, ⟨"§ 8, stk. 9", "8", 5⟩, ⟨"§ 8, stk. 9", "8", 8⟩, ⟨"§ 8, stk. 9", "8", 7⟩, ⟨"§ 8, stk. 10", "8", 2⟩, ⟨"§ 9", "8", 5⟩, ⟨"§ 9", "8", 6⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 1", "8", 8⟩, ⟨"§ 13, stk. 1", "8", 9⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "8", 5⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 7", "§ 35", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250070030
