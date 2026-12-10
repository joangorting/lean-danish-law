import DkLaw.Basic

namespace DkLaw.D.B19890092305
open DkLaw

def law : Law :=
  ⟨"B19890092305", "/eli/lta/1989/923", "BEKH",
   "Bekendtgørelse om godkendelse af ændringer i vedtægt for Det danske Advokatsamfund", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "19", 5⟩, ⟨"§ 1", "43", 1⟩, ⟨"§ 1", "44", 5⟩, ⟨"§ 1", "45", 2⟩, ⟨"§ 1", "46", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 19", "missing_para"⟩, ⟨"§ 1", "§ 43", "missing_para"⟩, ⟨"§ 1", "§ 44", "missing_para"⟩, ⟨"§ 1", "§ 45", "missing_para"⟩, ⟨"§ 1", "§ 46", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890092305
