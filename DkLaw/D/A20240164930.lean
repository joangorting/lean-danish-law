import DkLaw.Basic

namespace DkLaw.D.A20240164930
open DkLaw

def law : Law :=
  ⟨"A20240164930", "/eli/lta/2024/1649", "LOVH",
   "Lov om gennemførelse af tillægsaftaler til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240164930
