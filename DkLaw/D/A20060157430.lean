import DkLaw.Basic

namespace DkLaw.D.A20060157430
open DkLaw

def law : Law :=
  ⟨"A20060157430", "/eli/lta/2006/1574", "LOVH",
   "Lov om indgåelse af protokol om ændring af dobbeltbeskatningsoverenskomsten mellem Danmark og Amerikas Forenede Stater", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060157430
