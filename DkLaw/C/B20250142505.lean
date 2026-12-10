import DkLaw.Basic
import DkLaw.D.A20250153729
import DkLaw.D.A20250153929
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250142505
open DkLaw

def extRefs_A20250153729_0 : List ExtParaRef := [⟨"§ 1", "A20250153729", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250153729", "6", 2⟩]
def expectedExtFaults_A20250153729_0 : List ParaFault := []
theorem ext_verified_A20250153729_0 : checkExtParaRefsTo DkLaw.D.A20250153729.law extRefs_A20250153729_0 = expectedExtFaults_A20250153729_0 := by decide +kernel

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250153929", "8 a", 4⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250142505
