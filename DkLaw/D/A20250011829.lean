import DkLaw.Basic

namespace DkLaw.D.A20250011829
open DkLaw

def law : Law :=
  ⟨"A20250011829", "/eli/lta/2025/118", "LBKH",
   "Bekendtgørelse af lov om specialundervisning for voksne", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "1 a" ⟨"repealed", 0, []⟩ (.node .leaf "1 b" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"repealed", 0, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "6 a" ⟨"active", 1, []⟩ (.node .leaf "6 b" ⟨"active", 6, []⟩ .leaf)) "6 c" ⟨"active", 9, []⟩ (.node (.node .leaf "6 d" ⟨"active", 3, []⟩ .leaf) "6 e" ⟨"active", 1, []⟩ .leaf))) "6 f" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "6 g" ⟨"active", 1, []⟩ .leaf) "6 h" ⟨"active", 6, []⟩ (.node .leaf "6 i" ⟨"active", 3, []⟩ .leaf)) "6 j" ⟨"active", 1, []⟩ (.node (.node .leaf "6 l" ⟨"active", 2, []⟩ .leaf) "6 m" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "7 a" ⟨"active", 2, []⟩ .leaf) "7 b" ⟨"active", 1, []⟩ (.node .leaf "7 c" ⟨"repealed", 0, []⟩ .leaf)) "7 d" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1 b", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1 b, stk. 1", "1", 1⟩, ⟨"§ 1 b, stk. 2", "1 b", 1⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 5", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "4", 4⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 3", "1", 3⟩, ⟨"§ 5, stk. 3", "1", 5⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "1", 5⟩, ⟨"§ 6 c, stk. 3", "6 c", 1⟩, ⟨"§ 6 h, stk. 1", "1", 2⟩, ⟨"§ 6 h, stk. 1", "1", 3⟩, ⟨"§ 6 i, stk. 3", "6 i", 1⟩, ⟨"§ 6 j", "6 b", 0⟩, ⟨"§ 6 j", "6 c", 4⟩, ⟨"§ 6 j", "6 c", 5⟩, ⟨"§ 6 j", "6 c", 6⟩, ⟨"§ 6 j", "6 c", 7⟩, ⟨"§ 6 j", "6 c", 8⟩, ⟨"§ 6 j", "6 c", 9⟩, ⟨"§ 6 j", "6 d", 0⟩, ⟨"§ 6 j", "6 g", 0⟩, ⟨"§ 6 j", "6 m", 1⟩, ⟨"§ 6 j", "6 m", 3⟩, ⟨"§ 6 m, stk. 2", "6 m", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7 a, stk. 2", "1", 2⟩, ⟨"§ 7 a, stk. 2", "1", 3⟩, ⟨"§ 7 a, stk. 2", "1", 5⟩, ⟨"§ 7 b", "1", 7⟩, ⟨"§ 7 d, stk. 1", "1", 3⟩, ⟨"§ 7 d, stk. 2", "6 h", 3⟩, ⟨"§ 7 d, stk. 2", "7 d", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250011829
