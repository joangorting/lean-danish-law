import DkLaw.Basic

namespace DkLaw.D.B20230170505
open DkLaw

def law : Law :=
  ⟨"B20230170505", "/eli/lta/2023/1705", "BEKH",
   "Bekendtgørelse om Den Supplerende Arbejdsmarkedspension for Førtidspensionister og Seniorpensionister", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 8, stk. 2", "11", 0⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 5", "3", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10", "3", 1⟩, ⟨"§ 11, stk. 1", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230170505
