import DkLaw.Basic

namespace DkLaw.D.A19040008830
open DkLaw

def law : Law :=
  ⟨"A19040008830", "/eli/lta/1904/88", "LOVH",
   "Lov om det lollandske Digelag (* 1)", "",
   (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 1", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19040008830
