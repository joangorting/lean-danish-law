import DkLaw.Basic

namespace DkLaw.D.B20150079205
open DkLaw

def law : Law :=
  ⟨"B20150079205", "/eli/lta/2015/792", "BEKH",
   "Bekendtgørelse om undtagelse af salg af statens faste ejendomme fra visse bestemmelser i lov om formidling af fast ejendom m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "19", 3⟩, ⟨"§ 1", "37", 1⟩, ⟨"§ 1", "39", 0⟩, ⟨"§ 1", "40", 0⟩, ⟨"§ 1", "41", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 19", "missing_para"⟩, ⟨"§ 1", "§ 37", "missing_para"⟩, ⟨"§ 1", "§ 39", "missing_para"⟩, ⟨"§ 1", "§ 40", "missing_para"⟩, ⟨"§ 1", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150079205
