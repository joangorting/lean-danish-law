import DkLaw.Basic

namespace DkLaw.D.B20260032405
open DkLaw

def law : Law :=
  ⟨"B20260032405", "/eli/lta/2026/324", "BEKH",
   "Bekendtgørelse om uddannelsen til kunstnerisk professionsbachelor i kunsthåndværk inden for glas og keramik", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 9, stk. 2", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 2", "2", 5⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "10", 2⟩, ⟨"§ 14, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260032405
