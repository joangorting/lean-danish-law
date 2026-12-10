import DkLaw.Basic

namespace DkLaw.D.B20230119105
open DkLaw

def law : Law :=
  ⟨"B20230119105", "/eli/lta/2023/1191", "BEKH",
   "Bekendtgørelse om klageadgang for afgørelser truffet af Partnerskab for børneforskning og Ph.d.-rådet for uddannelsesforskning ved Aarhus Universitet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230119105
