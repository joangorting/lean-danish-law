import DkLaw.Basic

namespace DkLaw.D.A20220165629
open DkLaw

def law : Law :=
  ⟨"A20220165629", "/eli/lta/2022/1656", "LBKH",
   "Bekendtgørelse af lov om dansk indfødsret", "Indfødsretsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "10 a" ⟨"repealed", 0, []⟩ .leaf)) "10 b" ⟨"repealed", 0, []⟩ (.node (.node .leaf "10 c" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 9, []⟩ .leaf))) "12 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf) "2 b" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)))) "3 a" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "4 a" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "5 a" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf))) "8 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "8 b" ⟨"active", 5, []⟩ .leaf) "8 c" ⟨"active", 1, []⟩ (.node .leaf "8 d" ⟨"active", 2, []⟩ .leaf)) "8 e" ⟨"active", 1, []⟩ (.node (.node .leaf "8 f" ⟨"active", 13, []⟩ .leaf) "9" ⟨"active", 2, []⟩ (.node .leaf "9 a" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4 a, stk. 1", "3", 0⟩, ⟨"§ 4 a, stk. 1", "4", 0⟩, ⟨"§ 4 a, stk. 2", "3", 0⟩, ⟨"§ 4 a, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5 a, stk. 2", "5 a", 1⟩, ⟨"§ 5 a, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 8 b, stk. 2", "8 b", 1⟩, ⟨"§ 8 b, stk. 4", "8 b", 3⟩, ⟨"§ 8 b, stk. 5", "8 b", 3⟩, ⟨"§ 8 c", "8 a", 0⟩, ⟨"§ 8 c", "8 b", 0⟩, ⟨"§ 8 d, stk. 1", "8 a", 0⟩, ⟨"§ 8 e", "8 a", 0⟩, ⟨"§ 8 f, stk. 1", "8 b", 3⟩, ⟨"§ 8 f, stk. 2", "8 b", 3⟩, ⟨"§ 8 f, stk. 3", "8 b", 3⟩, ⟨"§ 8 f, stk. 3", "8 b", 4⟩, ⟨"§ 8 f, stk. 3", "8 f", 1⟩, ⟨"§ 8 f, stk. 4", "8 f", 3⟩, ⟨"§ 8 f, stk. 5", "8 b", 3⟩, ⟨"§ 8 f, stk. 6", "8 b", 4⟩, ⟨"§ 8 f, stk. 6", "8 b", 3⟩, ⟨"§ 8 f, stk. 6", "8 f", 3⟩, ⟨"§ 8 f, stk. 7", "8 b", 4⟩, ⟨"§ 8 f, stk. 7", "8 b", 3⟩, ⟨"§ 8 f, stk. 7", "8 f", 3⟩, ⟨"§ 8 f, stk. 8", "8 f", 7⟩, ⟨"§ 8 f, stk. 9", "8 f", 7⟩, ⟨"§ 8 f, stk. 9", "8 f", 8⟩, ⟨"§ 8 f, stk. 10", "8 b", 4⟩, ⟨"§ 8 f, stk. 10", "8 b", 3⟩, ⟨"§ 8 f, stk. 10", "8 f", 7⟩, ⟨"§ 8 f, stk. 10", "8 f", 3⟩, ⟨"§ 8 f, stk. 11", "8 f", 3⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "5 a", 0⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 4", "3", 0⟩, ⟨"§ 12, stk. 4", "4", 0⟩, ⟨"§ 12 a, stk. 2", "12 a", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 4", "8", 1⟩, ⟨"§ 13, stk. 5", "3", 0⟩, ⟨"§ 13, stk. 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220165629
