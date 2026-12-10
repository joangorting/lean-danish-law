import DkLaw.Basic

namespace DkLaw.D.B20170019805
open DkLaw

def law : Law :=
  ⟨"B20170019805", "/eli/lta/2017/198", "BEKH",
   "Bekendtgørelse for Færøerne om en særlig ansvarsgrænse for skibe under 300 tons for andre krav end krav, der følger af personskader eller dødsfald", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "175", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 175", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170019805
