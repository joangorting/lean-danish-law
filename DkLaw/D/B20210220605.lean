import DkLaw.Basic

namespace DkLaw.D.B20210220605
open DkLaw

def law : Law :=
  ⟨"B20210220605", "/eli/lta/2021/2206", "BEKH",
   "Bekendtgørelse om regulering af beløb i bekendtgørelse om dækningsomfanget for ejerskifteforsikringer i henhold til lov om forbrugerbeskyttelse ved erhvervelse af fast ejendom m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210220605
