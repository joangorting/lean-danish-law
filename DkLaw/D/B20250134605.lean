import DkLaw.Basic

namespace DkLaw.D.B20250134605
open DkLaw

def law : Law :=
  ⟨"B20250134605", "/eli/lta/2025/1346", "BEKH",
   "Bekendtgørelse om krav til offentlige finansielle aktiviteter, som målrettes energirenoveringer, samt om prioritering af lavindkomsthusholdninger med en vis energibyrde ved visse aktiviteter til fremm", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250134605
