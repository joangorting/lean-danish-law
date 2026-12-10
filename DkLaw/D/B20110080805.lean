import DkLaw.Basic

namespace DkLaw.D.B20110080805
open DkLaw

def law : Law :=
  ⟨"B20110080805", "/eli/lta/2011/808", "BEKH",
   "Bekendtgørelse om bobestyrere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 4⟩, ⟨"§ 4", "2", 5⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "15", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 4⟩, ⟨"§ 21, stk. 4", "22", 3⟩, ⟨"§ 25, stk. 2", "24", 2⟩, ⟨"§ 28, stk. 1", "16", 0⟩, ⟨"§ 29, stk. 3", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110080805
