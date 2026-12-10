import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229

namespace DkLaw.C.B20130097705
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 16, stk. 1", "A20250129429", "152 c", 0⟩, ⟨"§ 16, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "354", 1⟩, ⟨"§ 16, stk. 2", "A20250129429", "354", 7⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 16, stk. 2", "A20250129429 § 354", "missing_para"⟩, ⟨"§ 16, stk. 2", "A20250129429 § 354", "missing_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043229", "343 s", 9⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20130097705
