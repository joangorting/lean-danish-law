import DkLaw.Basic

namespace DkLaw.D.A20220087030
open DkLaw

def law : Law :=
  ⟨"A20220087030", "/eli/lta/2022/870", "LOVH",
   "Lov om etablering af statsgaranti på en del af ejendomskreditaftalerne i landdistrikterne", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 9, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 2⟩, ⟨"§ 1", "3", 1⟩, ⟨"§ 2, stk. 3", "10", 3⟩, ⟨"§ 2, stk. 4", "12", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "11", 0⟩, ⟨"§ 7, stk. 3", "22", 2⟩, ⟨"§ 7, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 8, stk. 4", "13", 0⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 4", "19", 1⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 6", "3", 1⟩, ⟨"§ 14, stk. 6", "11", 0⟩, ⟨"§ 14, stk. 7", "3", 1⟩, ⟨"§ 14, stk. 7", "11", 0⟩, ⟨"§ 14, stk. 8", "3", 1⟩, ⟨"§ 14, stk. 9", "14", 1⟩, ⟨"§ 14, stk. 9", "14", 2⟩, ⟨"§ 14, stk. 9", "14", 3⟩, ⟨"§ 14, stk. 9", "14", 4⟩, ⟨"§ 14, stk. 9", "14", 5⟩, ⟨"§ 14, stk. 9", "14", 6⟩, ⟨"§ 14, stk. 9", "14", 7⟩, ⟨"§ 14, stk. 9", "14", 8⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 22, stk. 2", "12", 3⟩, ⟨"§ 22, stk. 2", "7", 4⟩, ⟨"§ 23", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220087030
