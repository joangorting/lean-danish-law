import DkLaw.Basic

namespace DkLaw.D.B20210104605
open DkLaw

def law : Law :=
  ⟨"B20210104605", "/eli/lta/2021/1046", "BEKH",
   "Bekendtgørelse om mærkning af fodtøj og etikettering og mærkning af tekstilprodukter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 18", "8", 0⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 18", "10", 0⟩, ⟨"§ 18", "11", 1⟩, ⟨"§ 18", "11", 2⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "13", 1⟩, ⟨"§ 18", "13", 2⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 18", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210104605
