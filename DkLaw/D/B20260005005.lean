import DkLaw.Basic

namespace DkLaw.D.B20260005005
open DkLaw

def law : Law :=
  ⟨"B20260005005", "/eli/lta/2026/50", "BEKH",
   "Bekendtgørelse om miljøvurdering af planlagte aktiviteter i områder uden for staters jurisdiktion", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 2, stk. 4", "15", 0⟩, ⟨"§ 2, stk. 4", "17", 0⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "15", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5", "16", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "16", 0⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 8", "16", 0⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 22", "16", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 23", "6", 1⟩, ⟨"§ 23", "16", 0⟩, ⟨"§ 24", "21", 0⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 25", "6", 1⟩, ⟨"§ 25", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260005005
