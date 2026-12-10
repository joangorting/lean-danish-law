import DkLaw.Basic

namespace DkLaw.D.A20210114829
open DkLaw

def law : Law :=
  ⟨"A20210114829", "/eli/lta/2021/1148", "LBKH",
   "Bekendtgørelse af lov om afgift af konsum-is", "Isafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node (.node .leaf "11" ⟨"active", 1, []⟩ .leaf) "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "4 a" ⟨"active", 7, []⟩ .leaf))) "5" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "5 a" ⟨"active", 3, []⟩ .leaf) "5 b" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ .leaf)) "8 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf) "9 a" ⟨"repealed", 0, []⟩ .leaf) "9 b" ⟨"repealed", 0, []⟩ (.node .leaf "9 c" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 7⟩, ⟨"§ 1, stk. 5", "3", 1⟩, ⟨"§ 1, stk. 6", "3", 0⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 2⟩, ⟨"§ 1, stk. 9", "1", 5⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 2, stk. 3", "7", 0⟩, ⟨"§ 2, stk. 3", "10", 0⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 6⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 4", "5 a", 1⟩, ⟨"§ 4, stk. 5", "3", 1⟩, ⟨"§ 4 a, stk. 2", "1", 0⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 6", "7", 0⟩, ⟨"§ 4 a, stk. 7", "4 a", 5⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5 a, stk. 1", "1", 6⟩, ⟨"§ 5 a, stk. 3", "7", 0⟩, ⟨"§ 5 b", "1", 1⟩, ⟨"§ 6", "1", 5⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 7", "7", 4⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 7, stk. 8", "7", 1⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 10, stk. 1", "1", 6⟩, ⟨"§ 10, stk. 1", "2", 4⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "4", 2⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "7", 3⟩, ⟨"§ 10, stk. 1", "7", 4⟩, ⟨"§ 10, stk. 1", "7", 5⟩, ⟨"§ 10, stk. 1", "3", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210114829
