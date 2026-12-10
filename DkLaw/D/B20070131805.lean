import DkLaw.Basic

namespace DkLaw.D.B20070131805
open DkLaw

def law : Law :=
  ⟨"B20070131805", "/eli/lta/2007/1318", "BEKH",
   "Bekendtgørelse om gasser til medicinsk brug", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23", "20", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 26", "26", 1⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 29, stk. 1", "2", 1⟩, ⟨"§ 29, stk. 1", "7", 0⟩, ⟨"§ 29, stk. 1", "19", 0⟩, ⟨"§ 29, stk. 1", "20", 0⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "23", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 1", "27", 0⟩, ⟨"§ 30, stk. 1", "1", 2⟩, ⟨"§ 30, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070131805
