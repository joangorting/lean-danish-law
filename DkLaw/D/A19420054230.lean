import DkLaw.Basic

namespace DkLaw.D.A19420054230
open DkLaw

def law : Law :=
  ⟨"A19420054230", "/eli/lta/1942/542", "LOVH",
   "Lov om Forlægning af Hillerød-Frederiksværk Jernbane paa Strækningen mellem Hillerød og Skævinge", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1 t", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 1 t", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19420054230
