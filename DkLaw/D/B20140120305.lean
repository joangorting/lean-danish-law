import DkLaw.Basic

namespace DkLaw.D.B20140120305
open DkLaw

def law : Law :=
  ⟨"B20140120305", "/eli/lta/2014/1203", "BEKH",
   "Bekendtgørelse om pristalsreguleret alderdomsopsparing i pengeinstitutter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 3", "6", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 7, stk. 1", "19", 0⟩, ⟨"§ 7, stk. 2", "19", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 3", "1", 2⟩, ⟨"§ 9, stk. 4", "6", 0⟩, ⟨"§ 9, stk. 4", "7", 3⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 4", "5", 1⟩, ⟨"§ 10, stk. 4", "5", 2⟩, ⟨"§ 10, stk. 4", "5", 3⟩, ⟨"§ 10, stk. 4", "5", 4⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 3", "18", 0⟩, ⟨"§ 11, stk. 3", "19", 0⟩, ⟨"§ 11, stk. 5", "14", 1⟩, ⟨"§ 11, stk. 5", "14", 2⟩, ⟨"§ 11, stk. 5", "15", 2⟩, ⟨"§ 13, stk. 1", "11", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 2", "10", 4⟩, ⟨"§ 18, stk. 3", "19", 0⟩, ⟨"§ 18, stk. 4", "6", 0⟩, ⟨"§ 18, stk. 4", "7", 3⟩, ⟨"§ 19, stk. 2", "20", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 3", "11", 3⟩, ⟨"§ 19, stk. 4", "18", 4⟩, ⟨"§ 20", "19", 2⟩, ⟨"§ 21, stk. 4", "8", 2⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 28, stk. 1", "23", 0⟩, ⟨"§ 28, stk. 1", "26", 0⟩, ⟨"§ 28, stk. 2", "27", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 29", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140120305
