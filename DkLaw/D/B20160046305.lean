import DkLaw.Basic

namespace DkLaw.D.B20160046305
open DkLaw

def law : Law :=
  ⟨"B20160046305", "/eli/lta/2016/463", "BEKH",
   "Bekendtgørelse om beskyttelse mod risici ved eksponering for elektromagnetiske felter i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 3", "17", 0⟩, ⟨"§ 9, stk. 2", "14", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "15", 0⟩, ⟨"§ 10", "20", 2⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "18", 0⟩, ⟨"§ 11", "20", 2⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "16", 0⟩, ⟨"§ 12", "18", 0⟩, ⟨"§ 12", "20", 2⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "19", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "6", 1⟩, ⟨"§ 20, stk. 2", "14", 3⟩, ⟨"§ 20, stk. 2", "14", 4⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 22, stk. 1", "21", 3⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 25, stk. 1", "4", 0⟩, ⟨"§ 25, stk. 1", "6", 0⟩, ⟨"§ 25, stk. 1", "8", 0⟩, ⟨"§ 25, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 2", "4", 0⟩, ⟨"§ 25, stk. 2", "19", 0⟩, ⟨"§ 25, stk. 2", "21", 1⟩, ⟨"§ 25, stk. 2", "21", 3⟩, ⟨"§ 25, stk. 2", "21", 4⟩, ⟨"§ 25, stk. 2", "22", 1⟩, ⟨"§ 25, stk. 2", "22", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160046305
