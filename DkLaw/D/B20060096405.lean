import DkLaw.Basic

namespace DkLaw.D.B20060096405
open DkLaw

def law : Law :=
  ⟨"B20060096405", "/eli/lta/2006/964", "BEKH",
   "Bekendtgørelse om oplysningspligt ved salg af andele i andelsboligforeninger under stiftelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "20", 1⟩, ⟨"§ 1", "20", 3⟩, ⟨"§ 1", "20", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 20", "missing_para"⟩, ⟨"§ 1", "§ 20", "missing_para"⟩, ⟨"§ 1", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060096405
