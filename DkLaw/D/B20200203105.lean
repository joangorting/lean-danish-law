import DkLaw.Basic

namespace DkLaw.D.B20200203105
open DkLaw

def law : Law :=
  ⟨"B20200203105", "/eli/lta/2020/2031", "BEKH",
   "Bekendtgørelse for Færøerne om fordelingen af forretningerne mellem Statsadvokaten i København og Statsadvokaten for Særlig Økonomisk og International Kriminalitet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200203105
