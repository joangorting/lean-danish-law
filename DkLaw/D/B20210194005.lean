import DkLaw.Basic

namespace DkLaw.D.B20210194005
open DkLaw

def law : Law :=
  ⟨"B20210194005", "/eli/lta/2021/1940", "BEKH",
   "Bekendtgørelse om begrænsning af visse luftforurenende emissioner fra store fyringsanlæg", "Store fyrbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 6, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 1", "12", 0⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 8, stk. 2", "9", 1⟩, ⟨"§ 8, stk. 2", "9", 2⟩, ⟨"§ 8, stk. 2", "13", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "4", 1⟩, ⟨"§ 14, stk. 2", "4", 2⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 3", "8", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 17", "9", 3⟩, ⟨"§ 17", "16", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 5", "21", 0⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 18, stk. 6", "19", 4⟩, ⟨"§ 19, stk. 4", "18", 6⟩, ⟨"§ 21, stk. 1", "18", 1⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "18", 1⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "5", 0⟩, ⟨"§ 23, stk. 1", "9", 3⟩, ⟨"§ 23, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 1", "11", 1⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "12", 3⟩, ⟨"§ 23, stk. 1", "16", 1⟩, ⟨"§ 25", "10", 1⟩, ⟨"§ 25", "10", 3⟩, ⟨"§ 25", "12", 2⟩, ⟨"§ 25", "13", 0⟩, ⟨"§ 25", "14", 0⟩, ⟨"§ 25", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210194005
