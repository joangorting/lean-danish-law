import DkLaw.Basic

namespace DkLaw.D.A20200135429
open DkLaw

def law : Law :=
  ⟨"A20200135429", "/eli/lta/2020/1354", "LBKH",
   "Bekendtgørelse af lov om film", "Filmloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "17 a" ⟨"active", 1, []⟩ .leaf)) "18" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 8, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 9, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 3, stk. 7", "4", 4⟩, ⟨"§ 3, stk. 7", "4", 5⟩, ⟨"§ 4, stk. 4", "6", 0⟩, ⟨"§ 4, stk. 5", "6", 0⟩, ⟨"§ 4, stk. 6", "8", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 3", "9", 0⟩, ⟨"§ 8, stk. 7", "4", 4⟩, ⟨"§ 8, stk. 7", "4", 5⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 9", "8", 3⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "3", 4⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 23, stk. 2", "20", 1⟩, ⟨"§ 24, stk. 4", "17 a", 0⟩, ⟨"§ 25, stk. 1", "20", 1⟩, ⟨"§ 25, stk. 1", "21", 1⟩, ⟨"§ 25, stk. 2", "21", 2⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 4", "8", 0⟩, ⟨"§ 26, stk. 5", "9", 0⟩, ⟨"§ 26, stk. 7", "19", 0⟩, ⟨"§ 26, stk. 7", "21", 0⟩, ⟨"§ 26, stk. 8", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200135429
