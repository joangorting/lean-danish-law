import DkLaw.Basic
import DkLaw.D.A20250153729
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20260067905
open DkLaw

def extRefs_A20250153729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250153729", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20250153729", "26", 4⟩]
def expectedExtFaults_A20250153729_0 : List ParaFault := []
theorem ext_verified_A20250153729_0 : checkExtParaRefsTo DkLaw.D.A20250153729.law extRefs_A20250153729_0 = expectedExtFaults_A20250153729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260043229", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "50", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2", "A20260046829", "8", 3⟩, ⟨"§ 2", "A20260046829", "8", 4⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20260067905
