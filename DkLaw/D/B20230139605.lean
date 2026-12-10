import DkLaw.Basic

namespace DkLaw.D.B20230139605
open DkLaw

def law : Law :=
  ⟨"B20230139605", "/eli/lta/2023/1396", "BEKH",
   "Bekendtgørelse om sikkerhedsrådgivere for jernbanetransport af farligt gods", "Sikkerhedsrådgiverbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3", "8", 0⟩, ⟨"§ 3", "9", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "4", 2⟩, ⟨"§ 14, stk. 1", "4", 3⟩, ⟨"§ 14, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230139605
