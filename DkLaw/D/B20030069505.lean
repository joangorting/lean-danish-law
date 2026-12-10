import DkLaw.Basic

namespace DkLaw.D.B20030069505
open DkLaw

def law : Law :=
  ⟨"B20030069505", "/eli/lta/2003/695", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser og cirkulærer m.v. under Ministeriet for Videnskab, Teknologi og Udvikling", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030069505
