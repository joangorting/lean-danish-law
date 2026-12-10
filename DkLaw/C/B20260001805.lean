import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260079329

namespace DkLaw.C.B20260001805
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1", "A20240028029", "97 b", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1", "A20260079329", "69 k", 1⟩, ⟨"§ 1", "A20260079329", "75", 1⟩, ⟨"§ 1", "A20260079329", "69 k", 3⟩, ⟨"§ 2", "A20260079329", "75", 1⟩, ⟨"Indledning (hjemmel)", "A20260079329", "69 k", 8⟩, ⟨"Indledning (hjemmel)", "A20260079329", "75", 7⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20260001805
