import DkLaw.Basic

namespace DkLaw.D.B19890003605
open DkLaw

def law : Law :=
  ⟨"B19890003605", "/eli/lta/1989/36", "BEKH",
   "Bekendtgørelse om slettelse af visse selskaber af Erhvervs- og Selskabsstyrelsens register for aktie- og anpartsselskaber", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19890003605
