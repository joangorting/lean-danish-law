import DkLaw.Basic

namespace DkLaw.D.A20250060329
open DkLaw

def law : Law :=
  ⟨"A20250060329", "/eli/lta/2025/603", "LBKH",
   "Bekendtgørelse af lov om en børne- og ungeydelse", "Børne- og ungeydelsesloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 5, []⟩ (.node .leaf "10" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 10, []⟩ .leaf) "4 a" ⟨"active", 4, []⟩ .leaf))) "4 b" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "4 c" ⟨"active", 3, []⟩ .leaf) "4 d" ⟨"active", 3, []⟩ .leaf) "4 e" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf)) "6 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ .leaf) "8 a" ⟨"active", 2, []⟩ (.node (.node .leaf "8 b" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1 a, stk. 1", "1", 0⟩, ⟨"§ 1 a, stk. 4", "1 a", 1⟩, ⟨"§ 1 a, stk. 5", "1 a", 4⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "5", 3⟩, ⟨"§ 3", "5", 4⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 4", "4", 5⟩, ⟨"§ 4, stk. 4", "4", 10⟩, ⟨"§ 4, stk. 8", "2", 1⟩, ⟨"§ 4, stk. 9", "4", 1⟩, ⟨"§ 4, stk. 9", "4", 2⟩, ⟨"§ 4, stk. 9", "4", 3⟩, ⟨"§ 4, stk. 9", "4", 4⟩, ⟨"§ 4, stk. 9", "4", 5⟩, ⟨"§ 4, stk. 9", "4", 6⟩, ⟨"§ 4, stk. 9", "4", 7⟩, ⟨"§ 4, stk. 10", "4", 1⟩, ⟨"§ 4, stk. 10", "4", 3⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 1⟩, ⟨"§ 4 a, stk. 4", "4 a", 1⟩, ⟨"§ 4 a, stk. 4", "4 a", 2⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 4 b, stk. 3", "4 b", 1⟩, ⟨"§ 4 c, stk. 2", "4 c", 1⟩, ⟨"§ 4 c, stk. 3", "4 c", 1⟩, ⟨"§ 4 e, stk. 2", "4", 1⟩, ⟨"§ 4 e, stk. 2", "4", 7⟩, ⟨"§ 4 e, stk. 2", "4 e", 1⟩, ⟨"§ 4 e, stk. 3", "4 e", 1⟩, ⟨"§ 4 e, stk. 4", "4", 1⟩, ⟨"§ 4 e, stk. 4", "4", 5⟩, ⟨"§ 4 e, stk. 4", "4", 7⟩, ⟨"§ 4 e, stk. 4", "4 e", 1⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 3", "1", 3⟩, ⟨"§ 5, stk. 4", "1", 3⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8 a, stk. 1", "1", 0⟩, ⟨"§ 8 a, stk. 1", "12", 0⟩, ⟨"§ 8 a, stk. 1", "1 a", 0⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 8 b, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 1", "1 a", 0⟩, ⟨"§ 12, stk. 1", "8 a", 0⟩, ⟨"§ 13, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250060329
