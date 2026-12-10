import DkLaw.Basic

namespace DkLaw.D.B20170140805
open DkLaw

def law : Law :=
  ⟨"B20170140805", "/eli/lta/2017/1408", "BEKH",
   "Bekendtgørelse om vagtvirksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 26, stk. 2", "1", 0⟩, ⟨"§ 26, stk. 2", "8", 0⟩, ⟨"§ 26, stk. 3", "9", 0⟩, ⟨"§ 28, stk. 2", "17", 0⟩, ⟨"§ 28, stk. 2", "18", 0⟩, ⟨"§ 28, stk. 2", "21", 0⟩, ⟨"§ 28, stk. 2", "23", 0⟩, ⟨"§ 28, stk. 3", "19", 0⟩, ⟨"§ 28, stk. 3", "22", 0⟩, ⟨"§ 28, stk. 4", "24", 2⟩, ⟨"§ 29, stk. 1", "9", 0⟩, ⟨"§ 29, stk. 1", "10", 1⟩, ⟨"§ 29, stk. 1", "11", 0⟩, ⟨"§ 29, stk. 1", "16", 0⟩, ⟨"§ 29, stk. 1", "20", 0⟩, ⟨"§ 29, stk. 1", "22", 0⟩, ⟨"§ 29, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 1", "2", 0⟩, ⟨"§ 29, stk. 1", "17", 0⟩, ⟨"§ 29, stk. 1", "19", 0⟩, ⟨"§ 30, stk. 3", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170140805
