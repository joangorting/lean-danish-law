import DkLaw.Basic

namespace DkLaw.D.A20020043530
open DkLaw

def law : Law :=
  ⟨"A20020043530", "/eli/lta/2002/435", "LOVH",
   "Lov om ophævelse af lov om en generel arbejdsmiljøafgift", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 3", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 5", "missing_para"⟩, ⟨"§ 3", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020043530
