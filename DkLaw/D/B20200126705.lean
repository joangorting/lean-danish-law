import DkLaw.Basic

namespace DkLaw.D.B20200126705
open DkLaw

def law : Law :=
  ⟨"B20200126705", "/eli/lta/2020/1267", "BEKH",
   "Bekendtgørelse om godkendelse af nye to- og trehjulede køretøjer m.v", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "5", 1⟩, ⟨"§ 13, stk. 2", "3", 2⟩, ⟨"§ 13, stk. 2", "5", 3⟩, ⟨"§ 13, stk. 2", "9", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "3", 0⟩, ⟨"§ 16", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200126705
