import DkLaw.Basic

namespace DkLaw.D.B20230159305
open DkLaw

def law : Law :=
  ⟨"B20230159305", "/eli/lta/2023/1593", "BEKH",
   "Bekendtgørelse om hastighedsbegrænsning for Kommune Kujalleq, Kommuneqarfik Sermersooq, Qeqqata Kommunia, Kommune Qeqertalik og Avannaata Kommunia", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230159305
