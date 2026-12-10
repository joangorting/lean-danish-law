import DkLaw.Basic

namespace DkLaw.D.B20260110105
open DkLaw

def law : Law :=
  ⟨"B20260110105", "/eli/lta/2026/1101", "BEKH",
   "Bekendtgørelse om grænsekontrolsteder, inspektionscentre, kontrolsteder, faciliteter for videre transport, lagre til opbevaring af sendinger i transit og udgangssteder", "Grænsekontrolbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "16", 0⟩, ⟨"§ 12", "17", 0⟩, ⟨"§ 12", "20", 0⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "5", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "17", 2⟩, ⟨"§ 22, stk. 1", "18", 2⟩, ⟨"§ 22, stk. 1", "18", 3⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 1", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260110105
