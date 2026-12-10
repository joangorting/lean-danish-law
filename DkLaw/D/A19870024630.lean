import DkLaw.Basic

namespace DkLaw.D.A19870024630
open DkLaw

def law : Law :=
  ⟨"A19870024630", "/eli/lta/1987/246", "LOVH",
   "Lov om ændring af arbejdstilrettelæggelsen m.v. for underordnede sygehuslæger og om fornyelse og forlængelse af overenskomster for underordnede sygehuslæger m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 11", "2", 0⟩, ⟨"§ 11", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19870024630
