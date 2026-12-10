import DkLaw.Basic

namespace DkLaw.D.B19980002805
open DkLaw

def law : Law :=
  ⟨"B19980002805", "/eli/lta/1998/28", "BEKH",
   "Bekendtgørelse af York - Antwerpen reglerne af 1990 (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "461", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 461", "missing_para"⟩, ⟨"§ 2", "§ 4", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980002805
