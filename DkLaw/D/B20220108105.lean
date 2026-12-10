import DkLaw.Basic

namespace DkLaw.D.B20220108105
open DkLaw

def law : Law :=
  ⟨"B20220108105", "/eli/lta/2022/1081", "BEKH",
   "Bekendtgørelse om auktion af fangstrettigheder", "Auktionsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "3", 2⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7, stk. 2", "3", 2⟩, ⟨"§ 7, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 4", "8", 1⟩, ⟨"§ 10", "7", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220108105
