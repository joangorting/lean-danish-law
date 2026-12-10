import DkLaw.Basic

namespace DkLaw.D.B20240078605
open DkLaw

def law : Law :=
  ⟨"B20240078605", "/eli/lta/2024/786", "BEKH",
   "Bekendtgørelse for Færøerne om fuldbyrdelse af straf på bopælen under intensiv overvågning og kontrol (bekendtgørelse om strafudståelse på bopælen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 3⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 18", "20", 0⟩, ⟨"§ 18", "21", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22, stk. 2", "10", 0⟩, ⟨"§ 22, stk. 2", "11", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 25, stk. 3", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240078605
