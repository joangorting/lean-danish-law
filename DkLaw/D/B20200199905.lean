import DkLaw.Basic

namespace DkLaw.D.B20200199905
open DkLaw

def law : Law :=
  ⟨"B20200199905", "/eli/lta/2020/1999", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af radiofrekvenser uden tilladelse samt om radioprøver og kaldesignaler m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 7, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf)) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 2, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "40" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 17, stk. 1", "7", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "8", 1⟩, ⟨"§ 17, stk. 5", "17", 4⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "20", 2⟩, ⟨"§ 28", "26", 0⟩, ⟨"§ 29, stk. 4", "29", 2⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "31", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 33, stk. 1", "30", 0⟩, ⟨"§ 34, stk. 1", "33", 0⟩, ⟨"§ 35", "33", 0⟩, ⟨"§ 35", "32", 2⟩, ⟨"§ 39, stk. 1", "22", 0⟩, ⟨"§ 39, stk. 1", "27", 0⟩, ⟨"§ 39, stk. 1", "34", 0⟩, ⟨"§ 39, stk. 1", "36", 0⟩, ⟨"§ 39, stk. 1", "37", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200199905
