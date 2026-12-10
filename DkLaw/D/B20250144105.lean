import DkLaw.Basic

namespace DkLaw.D.B20250144105
open DkLaw

def law : Law :=
  ⟨"B20250144105", "/eli/lta/2025/1441", "BEKH",
   "Bekendtgørelse om krav til prøver og erhvervelse af beviser for fritidssejlere samt til udbydere af prøver m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "20" ⟨"active", 5, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 6, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node .leaf "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 10, stk. 2", "4", 2⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12, stk. 2", "16", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 17, stk. 2", "30", 0⟩, ⟨"§ 17, stk. 2", "31", 0⟩, ⟨"§ 20, stk. 1", "20", 3⟩, ⟨"§ 21, stk. 2", "4", 2⟩, ⟨"§ 23, stk. 1", "2", 0⟩, ⟨"§ 23, stk. 1", "8", 0⟩, ⟨"§ 23, stk. 2", "2", 0⟩, ⟨"§ 23, stk. 2", "4", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 23, stk. 6", "23", 5⟩, ⟨"§ 24, stk. 1", "8", 0⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 27", "2", 0⟩, ⟨"§ 27", "8", 0⟩, ⟨"§ 27", "4", 2⟩, ⟨"§ 28, stk. 3", "8", 0⟩, ⟨"§ 30, stk. 1", "2", 0⟩, ⟨"§ 30, stk. 1", "8", 0⟩, ⟨"§ 30, stk. 1", "4", 2⟩, ⟨"§ 31", "30", 4⟩, ⟨"§ 31", "2", 0⟩, ⟨"§ 31", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250144105
