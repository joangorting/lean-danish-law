import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260002505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 13", "A20140043329", "27", 0⟩, ⟨"§ 14, stk. 1", "A20140043329", "3", 0⟩, ⟨"§ 14, stk. 2", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13", "A20250129429", "152", 0⟩, ⟨"§ 13", "A20250129429", "152 b", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260044229", "81 a", 0⟩, ⟨"§ 3, stk. 2", "A20260044229", "81 a", 2⟩, ⟨"§ 4", "A20260044229", "81 a", 1⟩, ⟨"§ 13", "A20260044229", "79", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 a", 12⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260002505
