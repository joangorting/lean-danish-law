import DkLaw.Basic

namespace DkLaw.D.A20190127029
open DkLaw

def law : Law :=
  ⟨"A20190127029", "/eli/lta/2019/1270", "LBKH",
   "Bekendtgørelse af lov om politiets virksomhed", "Politiloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "2 a" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 3, []⟩ .leaf)) "20 a" ⟨"active", 3, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "24 a" ⟨"active", 2, []⟩ .leaf) "24 b" ⟨"active", 2, []⟩ .leaf) "24 c" ⟨"active", 1, []⟩ (.node .leaf "24 d" ⟨"active", 2, []⟩ .leaf)) "24 e" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "6 a" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 a, stk. 1", "2", 0⟩, ⟨"§ 2 a, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6 a, stk. 2", "6 a", 1⟩, ⟨"§ 6 a, stk. 3", "6 a", 1⟩, ⟨"§ 7, stk. 2", "23", 0⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "3", 0⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 4", "3", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 4", "3", 0⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 4", "3", 0⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 24 a, stk. 2", "24 a", 1⟩, ⟨"§ 24 b, stk. 1", "24 a", 0⟩, ⟨"§ 24 c", "24 b", 2⟩, ⟨"§ 24 d, stk. 2", "24 d", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190127029
