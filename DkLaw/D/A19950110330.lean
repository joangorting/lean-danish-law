import DkLaw.Basic

namespace DkLaw.D.A19950110330
open DkLaw

def law : Law :=
  ⟨"A19950110330", "/eli/lta/1995/1103", "LOVH",
   "Lov om ophævelse af lov om forbrugsbegrænsende foranstaltninger (Ophævelse af grammofonpladeafgiften)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 8, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19950110330
