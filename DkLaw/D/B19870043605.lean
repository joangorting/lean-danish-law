import DkLaw.Basic

namespace DkLaw.D.B19870043605
open DkLaw

def law : Law :=
  ⟨"B19870043605", "/eli/lta/1987/436", "BEKH",
   "Bekendtgørelse om ophævelse af §§ 16 og 17 i lov om apotekervæsenet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "16", 0⟩, ⟨"§ 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 16", "missing_para"⟩, ⟨"§ 1", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19870043605
