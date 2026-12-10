import DkLaw.Basic

namespace DkLaw.D.B20240055805
open DkLaw

def law : Law :=
  ⟨"B20240055805", "/eli/lta/2024/558", "BEKH",
   "Bekendtgørelse om produktgodkendelsesprocedurer for detailbankprodukter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 2", "19", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 12, stk. 2", "6", 1⟩, ⟨"§ 12, stk. 2", "6", 3⟩, ⟨"§ 14", "13", 1⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 15", "6", 0⟩, ⟨"§ 15", "6", 3⟩, ⟨"§ 16", "18", 0⟩, ⟨"§ 16", "6", 0⟩, ⟨"§ 17", "12", 1⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 20", "13", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21", "4", 0⟩, ⟨"§ 21", "12", 0⟩, ⟨"§ 21", "23", 0⟩, ⟨"§ 22", "13", 0⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 24, stk. 1", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240055805
