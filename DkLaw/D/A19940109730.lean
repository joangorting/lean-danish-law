import DkLaw.Basic

namespace DkLaw.D.A19940109730
open DkLaw

def law : Law :=
  ⟨"A19940109730", "/eli/lta/1994/1097", "LOVH",
   "Lov om indfødsrets meddelelse og ændring af lov om dansk indfødsret", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 12", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19940109730
