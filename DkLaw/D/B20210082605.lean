import DkLaw.Basic

namespace DkLaw.D.B20210082605
open DkLaw

def law : Law :=
  ⟨"B20210082605", "/eli/lta/2021/826", "BEKH",
   "Bekendtgørelse om særskilt vederlæggelse af bestyrelsesmedlemmer ved visse uddannelsesinstitutioner på Børne- og Undervisningsministeriets område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210082605
