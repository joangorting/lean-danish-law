import DkLaw.Basic

namespace DkLaw.D.B20160097605
open DkLaw

def law : Law :=
  ⟨"B20160097605", "/eli/lta/2016/976", "BEKH",
   "Bekendtgørelse om cyklers indretning og udstyr m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 5, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 2, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node .leaf "41" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "25", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 21, stk. 1", "21", 2⟩, ⟨"§ 22", "33", 0⟩, ⟨"§ 26, stk. 1", "6", 0⟩, ⟨"§ 28", "8", 0⟩, ⟨"§ 28", "15", 0⟩, ⟨"§ 28", "17", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 28", "23", 0⟩, ⟨"§ 29", "3", 0⟩, ⟨"§ 29", "5", 0⟩, ⟨"§ 29", "7", 0⟩, ⟨"§ 29", "24", 0⟩, ⟨"§ 29", "26", 0⟩, ⟨"§ 30", "27", 0⟩, ⟨"§ 31", "8", 0⟩, ⟨"§ 31", "10", 0⟩, ⟨"§ 31", "32", 0⟩, ⟨"§ 31", "33", 0⟩, ⟨"§ 34, stk. 2", "7", 0⟩, ⟨"§ 38, stk. 1", "2", 1⟩, ⟨"§ 38, stk. 1", "2", 3⟩, ⟨"§ 38, stk. 1", "3", 0⟩, ⟨"§ 38, stk. 1", "10", 0⟩, ⟨"§ 38, stk. 1", "11", 1⟩, ⟨"§ 38, stk. 1", "11", 2⟩, ⟨"§ 38, stk. 1", "12", 0⟩, ⟨"§ 38, stk. 1", "13", 0⟩, ⟨"§ 38, stk. 1", "16", 0⟩, ⟨"§ 38, stk. 1", "20", 0⟩, ⟨"§ 38, stk. 1", "21", 2⟩, ⟨"§ 38, stk. 1", "22", 0⟩, ⟨"§ 38, stk. 1", "23", 0⟩, ⟨"§ 38, stk. 1", "24", 2⟩, ⟨"§ 38, stk. 1", "25", 0⟩, ⟨"§ 38, stk. 1", "27", 0⟩, ⟨"§ 38, stk. 1", "29", 0⟩, ⟨"§ 38, stk. 1", "33", 0⟩, ⟨"§ 38, stk. 1", "34", 1⟩, ⟨"§ 38, stk. 1", "35", 0⟩, ⟨"§ 38, stk. 1", "37", 0⟩, ⟨"§ 40", "8", 1⟩, ⟨"§ 41, stk. 2", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160097605
