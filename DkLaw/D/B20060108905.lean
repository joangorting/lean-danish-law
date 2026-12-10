import DkLaw.Basic

namespace DkLaw.D.B20060108905
open DkLaw

def law : Law :=
  ⟨"B20060108905", "/eli/lta/2006/1089", "BEKH",
   "Bekendtgørelse om regulering af beløb i henhold til lov om skifte af dødsboer", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "18", 1⟩, ⟨"§ 2", "18", 34⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 18", "missing_para"⟩, ⟨"§ 2", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060108905
