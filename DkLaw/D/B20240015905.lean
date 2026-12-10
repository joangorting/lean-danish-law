import DkLaw.Basic

namespace DkLaw.D.B20240015905
open DkLaw

def law : Law :=
  ⟨"B20240015905", "/eli/lta/2024/159", "BEKH",
   "Bekendtgørelse om optagelse på folketingsvalglisten af personer, der er ansat i den danske stat og beordret til tjeneste uden for riget, og som er folkeregistreret på Færøerne eller bopælsregistreret ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 5", "2", 2⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "4", 3⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 8", "4", 4⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "12", 2⟩, ⟨"§ 18, stk. 1", "13", 3⟩, ⟨"§ 18, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 20, stk. 2", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240015905
