import DkLaw.Basic

namespace DkLaw.D.A20200096330
open DkLaw

def law : Law :=
  ⟨"A20200096330", "/eli/lta/2020/963", "LOVH",
   "Lov om forbud mod udbud af opgavebesvarelser m.v. til eksaminander på en uddannelsesinstitution under Børne- og Undervisningsministeriet eller Uddannelses- og Forskningsministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200096330
