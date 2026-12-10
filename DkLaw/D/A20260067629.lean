import DkLaw.Basic

namespace DkLaw.D.A20260067629
open DkLaw

def law : Law :=
  ⟨"A20260067629", "/eli/lta/2026/676", "LBKH",
   "Bekendtgørelse af lov om ansættelse i stillinger i folkekirken m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "13 a" ⟨"active", 2, []⟩ .leaf) "13 b" ⟨"active", 2, []⟩ (.node .leaf "14" ⟨"active", 2, []⟩ .leaf))) "14 a" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "14 b" ⟨"active", 2, []⟩ .leaf) "14 c" ⟨"active", 2, []⟩ .leaf) "14 d" ⟨"active", 1, []⟩ (.node .leaf "14 e" ⟨"active", 1, []⟩ .leaf)) "14 f" ⟨"active", 1, []⟩ (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "24 a" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ (.node .leaf "9 a" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1 a, stk. 1", "1", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 2⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "8", 2⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 13", "11", 3⟩, ⟨"§ 13 a, stk. 2", "8", 0⟩, ⟨"§ 13 a, stk. 2", "13", 0⟩, ⟨"§ 13 a, stk. 2", "13 a", 1⟩, ⟨"§ 13 b, stk. 1", "8", 0⟩, ⟨"§ 13 b, stk. 1", "13 a", 0⟩, ⟨"§ 14 c, stk. 2", "14 c", 1⟩, ⟨"§ 14 f", "14", 0⟩, ⟨"§ 14 f", "14 d", 0⟩, ⟨"§ 20", "8", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260067629
