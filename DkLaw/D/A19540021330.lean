import DkLaw.Basic

namespace DkLaw.D.A19540021330
open DkLaw

def law : Law :=
  ⟨"A19540021330", "/eli/lta/1954/213", "LOVH",
   "Lov om undladelse af at foretage opkrævning af de i loven om ordning af afløbsforholdene ved Ringkøbing Fjord m.m. omhandlede lodsejerbidrag", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 4", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19540021330
