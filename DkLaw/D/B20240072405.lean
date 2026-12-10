import DkLaw.Basic

namespace DkLaw.D.B20240072405
open DkLaw

def law : Law :=
  ⟨"B20240072405", "/eli/lta/2024/724", "BEKH",
   "Bekendtgørelse om godkendelse af kontrolinstanser til godkendelse og efterprøvning af kvalitetsledelsessystemer for autoriserede og godkendte virksomheder på el-, vvs- og kloakinstallationsområdet og ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 2", "3", 1⟩, ⟨"§ 2", "3", 2⟩, ⟨"§ 2", "3", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 11, stk. 2", "4", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 2", "10", 0⟩, ⟨"§ 20", "12", 0⟩, ⟨"§ 22", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240072405
