import DkLaw.Basic

namespace DkLaw.D.B20120136405
open DkLaw

def law : Law :=
  ⟨"B20120136405", "/eli/lta/2012/1364", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om særlig ydelse efter § 74 i i lov om aktiv socialpolitik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "74", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 74", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120136405
