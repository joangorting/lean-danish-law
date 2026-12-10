import DkLaw.Basic

namespace DkLaw.D.A19960022330
open DkLaw

def law : Law :=
  ⟨"A19960022330", "/eli/lta/1996/223", "LOVH",
   "Lov om afregning af amtskommunernes og Frederiksberg Kommunes finansieringsgaranti for 1994 og om ændring af lov om kommunal udligning og generelle tilskud til kommuner og amtskommuner (Udsættelse af ", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "25", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 25", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19960022330
