import DkLaw.Basic

namespace DkLaw.D.B20040023605
open DkLaw

def law : Law :=
  ⟨"B20040023605", "/eli/lta/2004/236", "BEKH",
   "Bekendtgørelse om ændring af aftaler mellem Ministeriet for Fødevarer, Landbrug og Fiskeri, og DLR Kredit A/S, Nykredit A/S, Nordea Kredit Realkreditaktieselskab og Realkredit Danmark A/S samt om muli", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 0⟩, ⟨"§ 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 5", "missing_para"⟩, ⟨"§ 1", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040023605
