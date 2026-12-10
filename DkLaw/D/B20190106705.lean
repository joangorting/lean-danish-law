import DkLaw.Basic

namespace DkLaw.D.B20190106705
open DkLaw

def law : Law :=
  ⟨"B20190106705", "/eli/lta/2019/1067", "BEKH",
   "Bekendtgørelse om henlæggelse af opgaver og beføjelser til Slots- og Kulturstyrelsen på højskoleområdet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190106705
