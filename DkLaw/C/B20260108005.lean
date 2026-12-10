import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20250109730

namespace DkLaw.C.B20260108005
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

end DkLaw.C.B20260108005
