import DkLaw.Basic

namespace DkLaw.D.B20260027305
open DkLaw

def law : Law :=
  ⟨"B20260027305", "/eli/lta/2026/273", "BEKH",
   "Bekendtgørelse om varetægtsfængsling i surrogat på egen bopæl med elektronisk fodlænke", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "8", 5⟩, ⟨"§ 2, stk. 2", "10", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 4", "8", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 7", "17", 0⟩, ⟨"§ 7", "18", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 5", "10", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 13", "8", 2⟩, ⟨"§ 14", "8", 2⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 19", "4", 0⟩, ⟨"§ 19", "3", 1⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 20", "4", 0⟩, ⟨"§ 21", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260027305
