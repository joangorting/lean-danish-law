import DkLaw.Basic

namespace DkLaw.D.B20220136205
open DkLaw

def law : Law :=
  ⟨"B20220136205", "/eli/lta/2022/1362", "BEKH",
   "Bekendtgørelse om midlertidig maritim omstillingspulje for Brexit-ramte virksomheder i den maritime sektor", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 9, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 2", "7", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "5", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 2", "13", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220136205
