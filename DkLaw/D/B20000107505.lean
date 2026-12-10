import DkLaw.Basic

namespace DkLaw.D.B20000107505
open DkLaw

def law : Law :=
  ⟨"B20000107505", "/eli/lta/2000/1075", "BEKH",
   "Bekendtgørelse om unge flygtninges adgang til at opnå bolig i visse selvejende ungdomsboliginstitutioner (kollegier)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000107505
