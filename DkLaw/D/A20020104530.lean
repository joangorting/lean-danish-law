import DkLaw.Basic

namespace DkLaw.D.A20020104530
open DkLaw

def law : Law :=
  ⟨"A20020104530", "/eli/lta/2002/1045", "LOVH",
   "Lov om indfødsrets meddelelse", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2", "missing_para"⟩, ⟨"§ 1", "§ 3", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020104530
