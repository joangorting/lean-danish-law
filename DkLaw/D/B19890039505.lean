import DkLaw.Basic

namespace DkLaw.D.B19890039505
open DkLaw

def law : Law :=
  ⟨"B19890039505", "/eli/lta/1989/395", "BEKH",
   "Bekendtgørelse om ophævelse af aldersgrænsen for medlemmer af Jordlovsudvalget og jordbrugskommissionerne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "32", 3⟩, ⟨"§ 1", "34", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 32", "missing_para"⟩, ⟨"§ 1", "§ 34", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890039505
