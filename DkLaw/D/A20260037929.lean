import DkLaw.Basic

namespace DkLaw.D.A20260037929
open DkLaw

def law : Law :=
  ⟨"A20260037929", "/eli/lta/2026/379", "LBKH",
   "Bekendtgørelse af lov om befordringsrabat til uddannelsessøgende i ungdomsuddannelser m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 7, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "17 a" ⟨"active", 1, []⟩ .leaf)) "17 b" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf)) "8" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "9" ⟨"active", 6, []⟩ .leaf) "9 a" ⟨"active", 3, []⟩ .leaf) "9 b" ⟨"active", 2, []⟩ (.node (.node .leaf "9 c" ⟨"active", 4, []⟩ .leaf) "9 d" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "9", 2⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 4", "9", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7, stk. 2", "9 a", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9 a, stk. 1", "2", 0⟩, ⟨"§ 9 a, stk. 1", "7", 0⟩, ⟨"§ 9 a, stk. 2", "7", 0⟩, ⟨"§ 9 a, stk. 2", "9 a", 1⟩, ⟨"§ 9 a, stk. 3", "9 a", 1⟩, ⟨"§ 9 b, stk. 1", "9", 0⟩, ⟨"§ 9 c, stk. 1", "9 b", 1⟩, ⟨"§ 9 c, stk. 2", "9 c", 1⟩, ⟨"§ 9 c, stk. 3", "9 b", 0⟩, ⟨"§ 9 d", "9 b", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "7", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "4", 2⟩, ⟨"§ 13, stk. 2", "9", 3⟩, ⟨"§ 13, stk. 2", "9", 4⟩, ⟨"§ 14", "9", 5⟩, ⟨"§ 14", "2", 1⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 1", "9", 3⟩, ⟨"§ 16, stk. 1", "9", 4⟩, ⟨"§ 16, stk. 1", "9 a", 0⟩, ⟨"§ 16, stk. 3", "9 b", 1⟩, ⟨"§ 16, stk. 4", "9 c", 1⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 17, stk. 2", "19", 0⟩, ⟨"§ 17, stk. 4", "7", 2⟩, ⟨"§ 17, stk. 4", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17, stk. 4", "§ 7, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260037929
