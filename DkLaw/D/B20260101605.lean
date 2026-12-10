import DkLaw.Basic

namespace DkLaw.D.B20260101605
open DkLaw

def law : Law :=
  ⟨"B20260101605", "/eli/lta/2026/1016", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved opgørelse af indtægtsgrundlaget for visse sociale ydelser for lønmodtagere, der gør tjeneste på skibe registreret i Dansk Internationalt Skibsregister", "DIS-bekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260101605
