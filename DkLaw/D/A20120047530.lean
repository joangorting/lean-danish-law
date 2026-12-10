import DkLaw.Basic

namespace DkLaw.D.A20120047530
open DkLaw

def law : Law :=
  ⟨"A20120047530", "/eli/lta/2012/475", "LOVH",
   "Lov om indgåelse af protokol til ændring af dobbeltbeskatningsoverenskomsten mellem Danmark og Brasilien", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120047530
