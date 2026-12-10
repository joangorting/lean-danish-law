import DkLaw.Basic
import DkLaw.D.A20100107929
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229
import DkLaw.D.A20260043329

namespace DkLaw.C.B20260079203
open DkLaw

def extRefs_A20100107929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20100107929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20100107929", "1", 3⟩]
def expectedExtFaults_A20100107929_0 : List ParaFault := []
theorem ext_verified_A20100107929_0 : checkExtParaRefsTo DkLaw.D.A20100107929.law extRefs_A20100107929_0 = expectedExtFaults_A20100107929_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 33, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 33, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20260043229", "345", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 2", "A20260043329", "1", 1⟩, ⟨"§ 28, stk. 1", "A20260043329", "7", 2⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20260079203
