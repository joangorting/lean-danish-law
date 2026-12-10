import DkLaw.Basic

namespace DkLaw.D.A19550013130
open DkLaw

def law : Law :=
  ⟨"A19550013130", "/eli/lta/1955/131", "LOVH",
   "Lov om visse domfældtes retsstilling med hensyn til udøvelse af rettigheder.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19550013130
