import DkLaw.Basic

namespace DkLaw.D.A20250130729
open DkLaw

def law : Law :=
  ⟨"A20250130729", "/eli/lta/2025/1307", "LBKH",
   "Bekendtgørelse af lov om indskud på etableringskonto og iværksætterkonto", "Etableringskontoloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "10 a" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"active", 10, []⟩ (.node (.node .leaf "11 a" ⟨"active", 3, []⟩ .leaf) "11 b" ⟨"active", 4, []⟩ .leaf)) "11 c" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "11 d" ⟨"active", 2, []⟩ .leaf) "12" ⟨"repealed", 0, []⟩ (.node .leaf "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node .leaf "14 a" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "16 a" ⟨"repealed", 0, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 10, []⟩ .leaf) "7 a" ⟨"repealed", 0, []⟩ .leaf) "7 b" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 7, stk. 1", "5", 6⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "10", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 7, stk. 8", "7", 5⟩, ⟨"§ 7, stk. 9", "7", 1⟩, ⟨"§ 7, stk. 10", "7", 2⟩, ⟨"§ 7, stk. 10", "11", 9⟩, ⟨"§ 7, stk. 10", "10", 0⟩, ⟨"§ 7 b", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 3", "9", 3⟩, ⟨"§ 10, stk. 4", "7", 0⟩, ⟨"§ 10, stk. 5", "9", 2⟩, ⟨"§ 10 a", "7", 0⟩, ⟨"§ 10 a", "9", 0⟩, ⟨"§ 10 a", "10", 0⟩, ⟨"§ 10 a", "11", 0⟩, ⟨"§ 10 a", "11 a", 0⟩, ⟨"§ 11, stk. 1", "9", 3⟩, ⟨"§ 11, stk. 2", "9", 3⟩, ⟨"§ 11, stk. 3", "14", 2⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "8", 0⟩, ⟨"§ 11, stk. 5", "9", 2⟩, ⟨"§ 11, stk. 5", "10", 0⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "14", 2⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 8", "11", 4⟩, ⟨"§ 11, stk. 8", "11", 7⟩, ⟨"§ 11, stk. 9", "7", 2⟩, ⟨"§ 11, stk. 9", "9", 3⟩, ⟨"§ 11, stk. 9", "5", 0⟩, ⟨"§ 11, stk. 10", "59", 2⟩, ⟨"§ 11 a, stk. 1", "4", 0⟩, ⟨"§ 11 a, stk. 1", "9", 2⟩, ⟨"§ 11 b, stk. 1", "5", 1⟩, ⟨"§ 11 b, stk. 2", "4", 2⟩, ⟨"§ 11 b, stk. 2", "9", 3⟩, ⟨"§ 11 b, stk. 2", "10", 3⟩, ⟨"§ 11 b, stk. 2", "11", 1⟩, ⟨"§ 11 b, stk. 2", "11", 9⟩, ⟨"§ 11 b, stk. 2", "15", 0⟩, ⟨"§ 11 c, stk. 2", "11 c", 1⟩, ⟨"§ 11 c, stk. 4", "11 c", 1⟩, ⟨"§ 11 d, stk. 1", "9", 0⟩, ⟨"§ 11 d, stk. 1", "10", 0⟩, ⟨"§ 11 d, stk. 1", "11", 0⟩, ⟨"§ 11 d, stk. 1", "11 a", 0⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 14, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 10", "§ 59", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250130729
