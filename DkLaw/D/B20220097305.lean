import DkLaw.Basic

namespace DkLaw.D.B20220097305
open DkLaw

def law : Law :=
  ⟨"B20220097305", "/eli/lta/2022/973", "BEKH",
   "Bekendtgørelse om outsourcing for kreditinstitutter m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 6, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 8, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5", "19", 0⟩, ⟨"§ 6, stk. 2", "21", 4⟩, ⟨"§ 6, stk. 2", "21", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 10, stk. 5", "19", 0⟩, ⟨"§ 10, stk. 5", "20", 0⟩, ⟨"§ 10, stk. 5", "23", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 2", "18", 0⟩, ⟨"§ 11, stk. 2", "20", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 5", "25", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 4", "21", 5⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 5", "5", 0⟩, ⟨"§ 23, stk. 5", "19", 0⟩, ⟨"§ 23, stk. 6", "19", 4⟩, ⟨"§ 25, stk. 2", "19", 0⟩, ⟨"§ 25, stk. 2", "23", 7⟩, ⟨"§ 25, stk. 2", "23", 8⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 30, stk. 1", "5", 0⟩, ⟨"§ 30, stk. 1", "11", 0⟩, ⟨"§ 30, stk. 1", "12", 1⟩, ⟨"§ 30, stk. 1", "12", 2⟩, ⟨"§ 30, stk. 1", "12", 3⟩, ⟨"§ 30, stk. 1", "12", 5⟩, ⟨"§ 30, stk. 1", "13", 0⟩, ⟨"§ 30, stk. 1", "14", 1⟩, ⟨"§ 30, stk. 1", "15", 0⟩, ⟨"§ 30, stk. 1", "16", 1⟩, ⟨"§ 30, stk. 1", "16", 2⟩, ⟨"§ 30, stk. 1", "16", 3⟩, ⟨"§ 30, stk. 1", "16", 5⟩, ⟨"§ 30, stk. 1", "17", 0⟩, ⟨"§ 30, stk. 1", "22", 0⟩, ⟨"§ 30, stk. 1", "23", 1⟩, ⟨"§ 30, stk. 1", "23", 4⟩, ⟨"§ 30, stk. 1", "23", 5⟩, ⟨"§ 30, stk. 1", "23", 6⟩, ⟨"§ 30, stk. 1", "23", 7⟩, ⟨"§ 30, stk. 1", "23", 8⟩, ⟨"§ 30, stk. 1", "24", 0⟩, ⟨"§ 30, stk. 1", "25", 0⟩, ⟨"§ 30, stk. 1", "27", 0⟩, ⟨"§ 30, stk. 1", "28", 0⟩, ⟨"§ 30, stk. 1", "32", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220097305
