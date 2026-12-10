import DkLaw.Basic

namespace DkLaw.D.B20240050205
open DkLaw

def law : Law :=
  ⟨"B20240050205", "/eli/lta/2024/502", "BEKH",
   "Bekendtgørelse om forsikringsselskabernes adgang til at behandle krav om betaling af udgifter til sygebehandling og hjælpemidler m.v. efter lov om arbejdsskadesikring", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240050205
