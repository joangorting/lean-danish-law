import DkLaw.Basic

namespace DkLaw.D.A20260096529
open DkLaw

def law : Law :=
  ⟨"A20260096529", "/eli/lta/2026/965", "LBKH",
   "Bekendtgørelse af lov om sikkerhed ved bestemte idrætsbegivenheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 8, []⟩ .leaf)) "2 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf))) "6 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "6 b" ⟨"active", 1, []⟩ .leaf) "6 c" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "8 a" ⟨"active", 1, []⟩ .leaf)) "8 b" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "8 c" ⟨"active", 2, []⟩ .leaf) "8 d" ⟨"active", 3, []⟩ .leaf) "8 e" ⟨"active", 3, []⟩ (.node (.node .leaf "8 f" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3 a", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 7", "2", 1⟩, ⟨"§ 2, stk. 8", "2", 1⟩, ⟨"§ 2, stk. 8", "2", 2⟩, ⟨"§ 2 a, stk. 1", "2", 5⟩, ⟨"§ 2 a, stk. 1", "2", 4⟩, ⟨"§ 2 a, stk. 2", "3", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 6⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6 c", "2", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8 c, stk. 2", "8 c", 1⟩, ⟨"§ 8 d, stk. 2", "8 d", 1⟩, ⟨"§ 8 d, stk. 3", "8 d", 1⟩, ⟨"§ 8 e, stk. 2", "8 e", 1⟩, ⟨"§ 8 e, stk. 3", "8 e", 1⟩, ⟨"§ 8 f, stk. 1", "8 f", 2⟩, ⟨"§ 8 f, stk. 2", "8 f", 1⟩, ⟨"§ 8 f, stk. 3", "8 f", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "3 a", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8 c", 0⟩, ⟨"§ 9, stk. 1", "8 a", 0⟩, ⟨"§ 9, stk. 1", "8 b", 0⟩, ⟨"§ 9, stk. 1", "8 d", 0⟩, ⟨"§ 9, stk. 1", "8 e", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260096529
