import DkLaw.Basic

namespace DkLaw.D.B20190103705
open DkLaw

def law : Law :=
  ⟨"B20190103705", "/eli/lta/2019/1037", "BEKH",
   "Bekendtgørelse om indberetning af oplysninger til Finanstilsynet om forbrugslånsvirksomheders kreditaftaler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190103705
