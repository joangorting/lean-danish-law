import DkLaw.Basic

namespace DkLaw.D.B20240042405
open DkLaw

def law : Law :=
  ⟨"B20240042405", "/eli/lta/2024/424", "BEKH",
   "Bekendtgørelse om godkendelse og kvalitetssikring af maritime uddannelser m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "12", 0⟩, ⟨"§ 5, stk. 2", "14", 0⟩, ⟨"§ 6, stk. 3", "12", 0⟩, ⟨"§ 6, stk. 3", "14", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 11", "14", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 3", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240042405
