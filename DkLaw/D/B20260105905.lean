import DkLaw.Basic

namespace DkLaw.D.B20260105905
open DkLaw

def law : Law :=
  ⟨"B20260105905", "/eli/lta/2026/1059", "BEKH",
   "Bekendtgørelse om sikkerhed ved bestemte idrætsbegivenheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 4⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 7", "2", 6⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "8", 6⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "4", 2⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "9", 1⟩, ⟨"§ 12", "9", 2⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 2⟩, ⟨"§ 13, stk. 3", "8", 6⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "2", 7⟩, ⟨"§ 15, stk. 2", "2", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260105905
