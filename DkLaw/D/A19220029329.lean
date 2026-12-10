import DkLaw.Basic

namespace DkLaw.D.A19220029329
open DkLaw

def law : Law :=
  ⟨"A19220029329", "/eli/lta/1922/293", "LBKH",
   "Bekendtgørelse af Lov Nr. 474 af 5. September 1920 om Erhvervelse af dansk Indfødsret i Anledning af de sønderjydske Landsdeles Indlemmelse i Danmark, saaledes som denne er ændret i Henhold til Lov af", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 5", "9", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 9", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19220029329
