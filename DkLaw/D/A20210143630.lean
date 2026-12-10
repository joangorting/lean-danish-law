import DkLaw.Basic

namespace DkLaw.D.A20210143630
open DkLaw

def law : Law :=
  ⟨"A20210143630", "/eli/lta/2021/1436", "LOVH",
   "Lov om beskyttelse af whistleblowere", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 4, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)))) "25" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 5, stk. 2", "12", 2⟩, ⟨"§ 5, stk. 2", "20", 2⟩, ⟨"§ 6", "1", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "1", 1⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "12", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 3", "1", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 15", "11", 1⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 1", "1", 1⟩, ⟨"§ 17, stk. 2", "1", 1⟩, ⟨"§ 17, stk. 3", "1", 1⟩, ⟨"§ 17, stk. 4", "2", 0⟩, ⟨"§ 18, stk. 2", "17", 0⟩, ⟨"§ 19", "20", 2⟩, ⟨"§ 20, stk. 2", "26", 4⟩, ⟨"§ 20, stk. 3", "1", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 23, stk. 1", "25", 0⟩, ⟨"§ 25, stk. 1", "11", 0⟩, ⟨"§ 25, stk. 1", "19", 0⟩, ⟨"§ 25, stk. 2", "26", 0⟩, ⟨"§ 25, stk. 3", "17", 0⟩, ⟨"§ 26, stk. 1", "11", 1⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 2", "1", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "11", 1⟩, ⟨"§ 26, stk. 3", "19", 0⟩, ⟨"§ 26, stk. 3", "1", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 28, stk. 1", "8", 2⟩, ⟨"§ 28, stk. 1", "8", 1⟩, ⟨"§ 28, stk. 2", "8", 1⟩, ⟨"§ 28, stk. 3", "7", 2⟩, ⟨"§ 29, stk. 2", "8", 2⟩, ⟨"§ 30, stk. 1", "25", 0⟩, ⟨"§ 30, stk. 2", "9", 0⟩, ⟨"§ 30, stk. 2", "10", 0⟩, ⟨"§ 30, stk. 2", "11", 0⟩, ⟨"§ 30, stk. 2", "12", 1⟩, ⟨"§ 30, stk. 2", "12", 2⟩, ⟨"§ 30, stk. 2", "13", 0⟩, ⟨"§ 30, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210143630
