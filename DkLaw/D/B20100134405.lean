import DkLaw.Basic

namespace DkLaw.D.B20100134405
open DkLaw

def law : Law :=
  ⟨"B20100134405", "/eli/lta/2010/1344", "BEKH",
   "Bekendtgørelse om forebyggende sundhedsydelser for børn og unge", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 5, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 3", "15", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 24, stk. 4", "67", 0⟩, ⟨"§ 25, stk. 2", "7", 2⟩, ⟨"§ 26, stk. 1", "24", 1⟩, ⟨"§ 26, stk. 2", "17", 0⟩, ⟨"§ 26, stk. 2", "24", 2⟩, ⟨"§ 26, stk. 2", "24", 3⟩, ⟨"§ 26, stk. 2", "24", 4⟩, ⟨"§ 26, stk. 2", "24", 5⟩, ⟨"§ 26, stk. 3", "24", 4⟩, ⟨"§ 26, stk. 4", "24", 5⟩, ⟨"§ 26, stk. 5", "2", 0⟩, ⟨"§ 27", "7", 0⟩, ⟨"§ 27", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 24, stk. 4", "§ 67", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100134405
