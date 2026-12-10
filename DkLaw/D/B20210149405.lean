import DkLaw.Basic

namespace DkLaw.D.B20210149405
open DkLaw

def law : Law :=
  ⟨"B20210149405", "/eli/lta/2021/1494", "BEKH",
   "Bekendtgørelse om gældsrådgivning til tidligere minkavlere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 11, stk. 2", "25", 0⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 2", "15", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "2", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "14", 2⟩, ⟨"§ 16, stk. 2", "15", 1⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23", "1", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 25", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210149405
