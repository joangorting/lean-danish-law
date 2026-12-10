import DkLaw.Basic

namespace DkLaw.D.B20130126005
open DkLaw

def law : Law :=
  ⟨"B20130126005", "/eli/lta/2013/1260", "BEKH",
   "Bekendtgørelse om udførelse og sløjfning af boringer og brønde på land", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 6", "30", 0⟩, ⟨"§ 9, stk. 6", "13", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "10", 3⟩, ⟨"§ 19, stk. 1", "10", 4⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "2", 0⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 2", "18", 2⟩, ⟨"§ 26, stk. 2", "18", 3⟩, ⟨"§ 32", "28", 0⟩, ⟨"§ 33, stk. 1", "4", 0⟩, ⟨"§ 33, stk. 1", "6", 2⟩, ⟨"§ 33, stk. 1", "18", 4⟩, ⟨"§ 33, stk. 1", "22", 2⟩, ⟨"§ 33, stk. 1", "9", 5⟩, ⟨"§ 33, stk. 1", "9", 6⟩, ⟨"§ 33, stk. 1", "10", 0⟩, ⟨"§ 33, stk. 1", "12", 0⟩, ⟨"§ 33, stk. 1", "13", 1⟩, ⟨"§ 33, stk. 1", "13", 2⟩, ⟨"§ 33, stk. 1", "14", 1⟩, ⟨"§ 33, stk. 1", "14", 2⟩, ⟨"§ 33, stk. 1", "15", 0⟩, ⟨"§ 33, stk. 1", "17", 0⟩, ⟨"§ 33, stk. 1", "19", 0⟩, ⟨"§ 33, stk. 1", "20", 0⟩, ⟨"§ 33, stk. 1", "21", 1⟩, ⟨"§ 33, stk. 1", "26", 1⟩, ⟨"§ 33, stk. 1", "29", 0⟩, ⟨"§ 33, stk. 1", "31", 0⟩, ⟨"§ 33, stk. 1", "18", 1⟩, ⟨"§ 33, stk. 1", "22", 0⟩, ⟨"§ 33, stk. 1", "26", 2⟩, ⟨"§ 33, stk. 1", "6", 3⟩, ⟨"§ 33, stk. 1", "18", 5⟩, ⟨"§ 33, stk. 1", "23", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "24", 0⟩, ⟨"§ 33, stk. 1", "25", 0⟩, ⟨"§ 33, stk. 1", "21", 2⟩, ⟨"§ 33, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130126005
