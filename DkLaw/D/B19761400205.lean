import DkLaw.Basic

namespace DkLaw.D.B19761400205
open DkLaw

def law : Law :=
  ⟨"B19761400205", "/eli/retsinfo/1976/14002", "BEKH",
   "Bekendtgørelse om Søby Rev vildtreservat", "",
   (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 2", "missing_para"⟩, ⟨"§ 4", "§ 3", "missing_para"⟩, ⟨"§ 4", "§ 5", "missing_para"⟩, ⟨"§ 4", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19761400205
