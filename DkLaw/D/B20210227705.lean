import DkLaw.Basic

namespace DkLaw.D.B20210227705
open DkLaw

def law : Law :=
  ⟨"B20210227705", "/eli/lta/2021/2277", "BEKH",
   "Bekendtgørelse om godkendelse af virksomheder til mærkning af træemballage i henhold til den internationale standard ISPM-15", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "4", 1⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210227705
