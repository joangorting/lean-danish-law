import DkLaw.Basic

namespace DkLaw.D.B20240052705
open DkLaw

def law : Law :=
  ⟨"B20240052705", "/eli/lta/2024/527", "BEKH",
   "Bekendtgørelse om supplerende forpligtelser ved flytning af dyr og avlsmateriale til andre medlemsstater og straffebestemmelser for overtrædelse af visse EU-retsakter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240052705
