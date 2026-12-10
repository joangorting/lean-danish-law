import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250125029

namespace DkLaw.C.B20250166305
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1", "A20240100829", "3", 3⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 2", "A20250125029", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "2", 2⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20250166305
