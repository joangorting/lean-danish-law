import DkLaw.Basic

namespace DkLaw.D.A20220001029
open DkLaw

def law : Law :=
  ⟨"A20220001029", "/eli/lta/2022/10", "LBKH",
   "Bekendtgørelse af lov om aflivning af og midlertidigt forbud mod hold af mink", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "10 a" ⟨"active", 4, []⟩ (.node (.node .leaf "10 b" ⟨"active", 1, []⟩ .leaf) "10 c" ⟨"active", 3, []⟩ .leaf)) "10 d" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "11" ⟨"active", 3, []⟩ .leaf) "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 9, []⟩ .leaf)) "8 a" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "8 b" ⟨"active", 3, []⟩ .leaf) "8 c" ⟨"active", 2, []⟩ .leaf) "8 d" ⟨"active", 1, []⟩ (.node (.node .leaf "8 e" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 1, stk. 2", "1", 4⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 5", "8 a", 0⟩, ⟨"§ 6, stk. 5", "8 b", 0⟩, ⟨"§ 6, stk. 5", "8 e", 2⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 3", "1", 1⟩, ⟨"§ 8, stk. 4", "8 e", 1⟩, ⟨"§ 8, stk. 5", "8 d", 0⟩, ⟨"§ 8, stk. 5", "8 e", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 8", "8 e", 1⟩, ⟨"§ 8, stk. 9", "8 e", 1⟩, ⟨"§ 8 a, stk. 1", "8", 3⟩, ⟨"§ 8 a, stk. 1", "8 a", 2⟩, ⟨"§ 8 a, stk. 1", "8 a", 3⟩, ⟨"§ 8 a, stk. 4", "8 a", 1⟩, ⟨"§ 8 a, stk. 4", "8 a", 2⟩, ⟨"§ 8 a, stk. 4", "8 a", 3⟩, ⟨"§ 8 a, stk. 5", "8 a", 4⟩, ⟨"§ 8 b, stk. 1", "8 a", 0⟩, ⟨"§ 8 b, stk. 1", "8", 3⟩, ⟨"§ 8 b, stk. 2", "8 b", 1⟩, ⟨"§ 8 b, stk. 3", "8 b", 1⟩, ⟨"§ 8 c, stk. 1", "8", 3⟩, ⟨"§ 8 c, stk. 1", "8 e", 1⟩, ⟨"§ 8 c, stk. 2", "8 c", 1⟩, ⟨"§ 8 d", "8", 3⟩, ⟨"§ 8 d", "8 e", 1⟩, ⟨"§ 8 e, stk. 1", "8", 3⟩, ⟨"§ 8 e, stk. 3", "8 e", 2⟩, ⟨"§ 10 a, stk. 2", "6", 5⟩, ⟨"§ 10 b", "8", 5⟩, ⟨"§ 10 c, stk. 1", "6", 5⟩, ⟨"§ 10 c, stk. 1", "8", 5⟩, ⟨"§ 10 d, stk. 1", "6", 5⟩, ⟨"§ 10 d, stk. 1", "8", 5⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "8", 0⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 4", "1", 4⟩, ⟨"§ 12, stk. 4", "1", 1⟩, ⟨"§ 12, stk. 4", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220001029
