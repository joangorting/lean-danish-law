import DkLaw.Basic

namespace DkLaw.D.A20200113129
open DkLaw

def law : Law :=
  ⟨"A20200113129", "/eli/lta/2020/1131", "LBKH",
   "Bekendtgørelse af lov om plantenyheder", "Plantenyhedsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 6, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"repealed", 0, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "23 a" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 4, []⟩ .leaf) "26 a" ⟨"active", 3, []⟩ (.node .leaf "26 b" ⟨"active", 5, []⟩ .leaf)) "26 c" ⟨"active", 2, []⟩ (.node (.node .leaf "26 d" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf))) "29" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 2", "22", 0⟩, ⟨"§ 5", "3", 3⟩, ⟨"§ 9, stk. 1", "21", 0⟩, ⟨"§ 10, stk. 3", "8", 1⟩, ⟨"§ 12, stk. 1", "21", 1⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 4", "1", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 19, stk. 1", "12", 3⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "16", 1⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "11", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 25", "3", 4⟩, ⟨"§ 25", "12", 2⟩, ⟨"§ 26, stk. 1", "16", 1⟩, ⟨"§ 26, stk. 1", "16", 3⟩, ⟨"§ 26, stk. 1", "16", 4⟩, ⟨"§ 26, stk. 2", "11", 1⟩, ⟨"§ 26, stk. 2", "20", 0⟩, ⟨"§ 26, stk. 3", "11", 4⟩, ⟨"§ 26, stk. 3", "16", 2⟩, ⟨"§ 26, stk. 3", "16", 5⟩, ⟨"§ 26 a, stk. 2", "26 a", 1⟩, ⟨"§ 26 b, stk. 3", "26 b", 1⟩, ⟨"§ 26 b, stk. 4", "26 b", 1⟩, ⟨"§ 26 b, stk. 5", "26 b", 1⟩, ⟨"§ 26 b, stk. 5", "26 b", 2⟩, ⟨"§ 26 c, stk. 1", "26 a", 0⟩, ⟨"§ 26 c, stk. 1", "26 b", 0⟩, ⟨"§ 26 d", "26 a", 0⟩, ⟨"§ 26 d", "26 c", 0⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28", "19", 1⟩, ⟨"§ 28", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200113129
