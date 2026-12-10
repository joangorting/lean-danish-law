import DkLaw.Basic

namespace DkLaw.D.B20240084505
open DkLaw

def law : Law :=
  ⟨"B20240084505", "/eli/lta/2024/845", "BEKH",
   "Bekendtgørelse om geologisk lagring af CO2 m.v.", "CCS-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 3", "11", 0⟩, ⟨"§ 4, stk. 1", "26", 2⟩, ⟨"§ 4, stk. 2", "26", 2⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "11", 1⟩, ⟨"§ 5", "11", 3⟩, ⟨"§ 5", "12", 0⟩, ⟨"§ 5", "14", 0⟩, ⟨"§ 5", "15", 0⟩, ⟨"§ 5", "16", 0⟩, ⟨"§ 5", "23", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "16", 0⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 4", "13", 1⟩, ⟨"§ 14, stk. 4", "10", 0⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 21, stk. 1", "20", 2⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 26, stk. 1", "18", 0⟩, ⟨"§ 26, stk. 1", "19", 1⟩, ⟨"§ 27", "19", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240084505
