import DkLaw.Basic

namespace DkLaw.D.B20230010205
open DkLaw

def law : Law :=
  ⟨"B20230010205", "/eli/lta/2023/102", "BEKH",
   "Bekendtgørelse om engangstilskud efter ansøgning til husstande omfattet af ekstraordinære prisstigninger i fyringssæsonen 2021-2022", "Varmecheckbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 2", "8", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 12, stk. 1", "13", 1⟩, ⟨"§ 12, stk. 1", "13", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230010205
