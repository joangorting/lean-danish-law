import DkLaw.Basic

namespace DkLaw.D.A20230068229
open DkLaw

def law : Law :=
  ⟨"A20230068229", "/eli/lta/2023/682", "LBKH",
   "Bekendtgørelse af lov om medicinsk udstyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "1 b" ⟨"repealed", 0, []⟩ (.node (.node .leaf "1 c" ⟨"repealed", 0, []⟩ .leaf) "1 d" ⟨"repealed", 0, []⟩ .leaf)) "1 e" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "2" ⟨"active", 2, [2]⟩ .leaf) "2 a" ⟨"active", 3, []⟩ .leaf) "2 b" ⟨"active", 5, []⟩ (.node .leaf "2 c" ⟨"active", 4, []⟩ .leaf))) "2 d" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2 e" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "5 a" ⟨"active", 2, []⟩ .leaf)) "5 b" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5 c" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 1⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 1⟩, ⟨"§ 2 b, stk. 4", "2 b", 1⟩, ⟨"§ 2 b, stk. 4", "2 b", 2⟩, ⟨"§ 2 b, stk. 4", "2 b", 3⟩, ⟨"§ 2 b, stk. 5", "2 b", 1⟩, ⟨"§ 2 b, stk. 5", "2 b", 2⟩, ⟨"§ 2 b, stk. 5", "2 b", 3⟩, ⟨"§ 2 c, stk. 1", "2 b", 1⟩, ⟨"§ 2 c, stk. 2", "2 b", 3⟩, ⟨"§ 2 c, stk. 4", "2 c", 1⟩, ⟨"§ 2 c, stk. 4", "2 c", 2⟩, ⟨"§ 2 c, stk. 4", "2 c", 3⟩, ⟨"§ 2 e, stk. 2", "2 e", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5 a, stk. 2", "5 a", 1⟩, ⟨"§ 5 b, stk. 1", "1 a", 0⟩, ⟨"§ 5 b, stk. 2", "3", 2⟩, ⟨"§ 5 b, stk. 2", "3", 3⟩, ⟨"§ 5 b, stk. 2", "3", 4⟩, ⟨"§ 5 b, stk. 3", "2", 0⟩, ⟨"§ 5 b, stk. 4", "2 a", 0⟩, ⟨"§ 5 b, stk. 5", "2 b", 0⟩, ⟨"§ 5 b, stk. 5", "2 c", 0⟩, ⟨"§ 5 b, stk. 6", "2 d", 0⟩, ⟨"§ 6, stk. 1", "1 e", 1⟩, ⟨"§ 6, stk. 1", "2 a", 1⟩, ⟨"§ 6, stk. 1", "2 b", 1⟩, ⟨"§ 6, stk. 1", "2 b", 2⟩, ⟨"§ 6, stk. 1", "2 b", 3⟩, ⟨"§ 6, stk. 1", "2 c", 1⟩, ⟨"§ 6, stk. 1", "2 c", 2⟩, ⟨"§ 6, stk. 1", "2 c", 3⟩, ⟨"§ 6, stk. 1", "2 e", 1⟩, ⟨"§ 6, stk. 1", "5 b", 4⟩, ⟨"§ 6, stk. 1", "5 b", 5⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 1", "5 b", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "5 a", 0⟩, ⟨"§ 6, stk. 1", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230068229
