import DkLaw.Basic

namespace DkLaw.D.A20260120230
open DkLaw

def law : Law :=
  ⟨"A20260120230", "/eli/lta/2026/1202", "LOVH",
   "Lov om produktansvar", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 1", "10", 5⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 4", "10", 0⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "7", 2⟩, ⟨"§ 13, stk. 3", "7", 0⟩, ⟨"§ 13, stk. 3", "9", 0⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 2", "7", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 20, stk. 1", "1", 0⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 2", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260120230
