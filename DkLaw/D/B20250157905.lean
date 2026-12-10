import DkLaw.Basic

namespace DkLaw.D.B20250157905
open DkLaw

def law : Law :=
  ⟨"B20250157905", "/eli/lta/2025/1579", "BEKH",
   "Bekendtgørelse om sikring af visse biologiske stoffer, fremføringsmidler og relateret materiale", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "11", 0⟩, ⟨"§ 5, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 3", "7", 0⟩, ⟨"§ 5, stk. 3", "16", 0⟩, ⟨"§ 5, stk. 3", "14", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "23", 0⟩, ⟨"§ 6, stk. 3", "8", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 13", "12", 3⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 2", "4", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "6", 2⟩, ⟨"§ 23, stk. 1", "8", 0⟩, ⟨"§ 23, stk. 1", "15", 0⟩, ⟨"§ 23, stk. 1", "16", 1⟩, ⟨"§ 23, stk. 1", "16", 3⟩, ⟨"§ 23, stk. 1", "17", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 2", "4", 0⟩, ⟨"§ 23, stk. 2", "6", 2⟩, ⟨"§ 23, stk. 2", "8", 0⟩, ⟨"§ 23, stk. 2", "9", 0⟩, ⟨"§ 23, stk. 2", "14", 0⟩, ⟨"§ 23, stk. 2", "15", 0⟩, ⟨"§ 23, stk. 2", "18", 1⟩, ⟨"§ 23, stk. 2", "18", 2⟩, ⟨"§ 23, stk. 2", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250157905
