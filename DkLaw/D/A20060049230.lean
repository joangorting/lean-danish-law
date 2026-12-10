import DkLaw.Basic

namespace DkLaw.D.A20060049230
open DkLaw

def law : Law :=
  ⟨"A20060049230", "/eli/lta/2006/492", "LOVH",
   "Lov om regulering af statstilskuddet til kommunerne i 2007 (opfølgning på aftale om den kommunale økonomi for 2006)", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060049230
