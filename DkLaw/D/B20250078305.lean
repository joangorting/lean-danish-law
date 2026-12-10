import DkLaw.Basic

namespace DkLaw.D.B20250078305
open DkLaw

def law : Law :=
  ⟨"B20250078305", "/eli/lta/2025/783", "BEKH",
   "Bekendtgørelse om kommunernes opkrævning af tilbagebetalingskrav efter lov om aktiv socialpolitik, § 125 i lov om en aktiv beskæftigelsesindsats, lov om en midlertidig jobpræmie til langtidsledige m.v", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "87", 0⟩, ⟨"§ 3", "11", 1⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "11", 1⟩, ⟨"§ 6, stk. 1", "16", 0⟩, ⟨"§ 6, stk. 1", "20", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 3", "7", 0⟩, ⟨"§ 8, stk. 3", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10", "92", 3⟩, ⟨"§ 15, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 87", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 20", "missing_para"⟩, ⟨"§ 10", "§ 92", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250078305
