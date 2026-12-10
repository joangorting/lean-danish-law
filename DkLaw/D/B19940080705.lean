import DkLaw.Basic

namespace DkLaw.D.B19940080705
open DkLaw

def law : Law :=
  ⟨"B19940080705", "/eli/lta/1994/807", "BEKH",
   "Bekendtgørelse om udvidelse af anvendelsesområdet for visse bestemmelser i lov om visse selskabers aflæggelse af årsregnskab m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2 a", 1⟩, ⟨"§ 1", "2 c", 0⟩, ⟨"§ 1", "2 e", 2⟩, ⟨"§ 1", "63 a", 3⟩, ⟨"§ 1", "63 b", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2 a", "missing_para"⟩, ⟨"§ 1", "§ 2 c", "missing_para"⟩, ⟨"§ 1", "§ 2 e", "missing_para"⟩, ⟨"§ 1", "§ 63 a", "missing_para"⟩, ⟨"§ 1", "§ 63 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940080705
