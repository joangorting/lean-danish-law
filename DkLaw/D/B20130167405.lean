import DkLaw.Basic

namespace DkLaw.D.B20130167405
open DkLaw

def law : Law :=
  ⟨"B20130167405", "/eli/lta/2013/1674", "BEKH",
   "Bekendtgørelse om revisionsinstruks for revision af statsligt, aktivitetsafhængigt tilskud i 2013 til regionernes sygehusvæsen mv. samt af aktivitetsbestemt, kommunal medfinansiering på sundhedsområde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130167405
