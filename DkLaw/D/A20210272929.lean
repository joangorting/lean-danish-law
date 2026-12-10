import DkLaw.Basic

namespace DkLaw.D.A20210272929
open DkLaw

def law : Law :=
  ⟨"A20210272929", "/eli/lta/2021/2729", "LBKH",
   "Bekendtgørelse af lov om afgift af lønsum m.v.", "Lønsumsafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "10 a" ⟨"repealed", 0, []⟩ .leaf)) "11" ⟨"repealed", 0, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"repealed", 0, []⟩ (.node .leaf "13 a" ⟨"repealed", 0, []⟩ .leaf))) "13 b" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf)) "17" ⟨"repealed", 0, []⟩ (.node (.node .leaf "17 a" ⟨"repealed", 0, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node .leaf "19" ⟨"repealed", 0, []⟩ .leaf)))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2 a" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf))) "6" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6 a" ⟨"active", 2, []⟩ .leaf) "6 b" ⟨"active", 6, []⟩ (.node .leaf "6 c" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 3", "4", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 4", "1", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 4", "4", 5⟩, ⟨"§ 5, stk. 5", "4", 1⟩, ⟨"§ 6, stk. 1", "6 a", 0⟩, ⟨"§ 6, stk. 1", "6 b", 0⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6 a, stk. 1", "4", 1⟩, ⟨"§ 6 a, stk. 1", "6 b", 0⟩, ⟨"§ 6 b, stk. 1", "6 a", 0⟩, ⟨"§ 6 b, stk. 1", "4", 1⟩, ⟨"§ 6 b, stk. 4", "6 a", 0⟩, ⟨"§ 6 b, stk. 5", "6 a", 1⟩, ⟨"§ 6 b, stk. 5", "6 a", 0⟩, ⟨"§ 6 b, stk. 5", "6 b", 1⟩, ⟨"§ 6 c", "4", 4⟩, ⟨"§ 6 c", "6 a", 0⟩, ⟨"§ 6 c", "6 b", 0⟩, ⟨"§ 6 c", "4", 1⟩, ⟨"§ 6 c", "6", 0⟩, ⟨"§ 6 c", "4", 2⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "6 a", 2⟩, ⟨"§ 10, stk. 3", "6 b", 2⟩, ⟨"§ 12", "3", 4⟩, ⟨"§ 12", "3", 3⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 18, stk. 1", "2", 1⟩, ⟨"§ 18, stk. 1", "3", 2⟩, ⟨"§ 18, stk. 1", "3", 3⟩, ⟨"§ 18, stk. 1", "6", 2⟩, ⟨"§ 18, stk. 1", "6 a", 2⟩, ⟨"§ 18, stk. 1", "6 b", 2⟩, ⟨"§ 18, stk. 1", "6 b", 3⟩, ⟨"§ 18, stk. 1", "10", 2⟩, ⟨"§ 18, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 1", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210272929
