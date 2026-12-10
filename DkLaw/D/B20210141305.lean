import DkLaw.Basic

namespace DkLaw.D.B20210141305
open DkLaw

def law : Law :=
  ⟨"B20210141305", "/eli/lta/2021/1413", "BEKH",
   "Bekendtgørelse om fiskeri og fredningsbælter omkring Sjælland", "Sjællandsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "16", 0⟩, ⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 1, stk. 1", "5", 2⟩, ⟨"§ 1, stk. 1", "5", 3⟩, ⟨"§ 1, stk. 1", "5", 4⟩, ⟨"§ 1, stk. 1", "6", 2⟩, ⟨"§ 1, stk. 1", "8", 3⟩, ⟨"§ 1, stk. 1", "9", 3⟩, ⟨"§ 1, stk. 1", "12", 2⟩, ⟨"§ 1, stk. 1", "12", 3⟩, ⟨"§ 1, stk. 1", "13", 2⟩, ⟨"§ 1, stk. 1", "13", 3⟩, ⟨"§ 1, stk. 1", "13", 4⟩, ⟨"§ 1, stk. 1", "15", 2⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 1, stk. 2", "14", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "17", 0⟩, ⟨"§ 1, stk. 2", "22", 0⟩, ⟨"§ 1, stk. 3", "5", 2⟩, ⟨"§ 1, stk. 3", "6", 3⟩, ⟨"§ 1, stk. 3", "8", 3⟩, ⟨"§ 1, stk. 3", "9", 3⟩, ⟨"§ 1, stk. 3", "12", 3⟩, ⟨"§ 1, stk. 3", "13", 2⟩, ⟨"§ 1, stk. 3", "18", 0⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 3", "1", 3⟩, ⟨"§ 8, stk. 3", "1", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "1", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "1", 3⟩, ⟨"§ 13, stk. 2", "1", 3⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 18", "1", 3⟩, ⟨"§ 23, stk. 1", "1", 1⟩, ⟨"§ 23, stk. 1", "1", 3⟩, ⟨"§ 23, stk. 1", "5", 2⟩, ⟨"§ 23, stk. 1", "5", 3⟩, ⟨"§ 23, stk. 1", "12", 2⟩, ⟨"§ 23, stk. 1", "13", 2⟩, ⟨"§ 23, stk. 1", "13", 3⟩, ⟨"§ 23, stk. 1", "13", 4⟩, ⟨"§ 23, stk. 1", "15", 2⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210141305
