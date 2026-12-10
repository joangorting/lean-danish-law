import DkLaw.Basic

namespace DkLaw.D.B20240072505
open DkLaw

def law : Law :=
  ⟨"B20240072505", "/eli/lta/2024/725", "BEKH",
   "Bekendtgørelse om kvalitetsledelsessystemer for autoriserede virksomheder på el-, vvs- og kloakinstallationsområdet og asbestområdet og for virksomheder med virksomhedsgodkendelse på gasområdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "12", 2⟩, ⟨"§ 4", "13", 0⟩, ⟨"§ 4", "14", 0⟩, ⟨"§ 4", "17", 0⟩, ⟨"§ 5, stk. 1", "11", 0⟩, ⟨"§ 5, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 3", "21", 0⟩, ⟨"§ 8", "23", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "11", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 2", "6", 0⟩, ⟨"§ 17, stk. 3", "19", 2⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240072505
