import DkLaw.Basic
import DkLaw.D.A20150052430
import DkLaw.D.A20260094029

namespace DkLaw.C.B20150115105
open DkLaw

def extRefs_A20150052430_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20150052430", "4", 3⟩, ⟨"§ 4, stk. 2", "A20150052430", "16", 2⟩, ⟨"§ 7", "A20150052430", "16", 2⟩, ⟨"§ 8, stk. 2", "A20150052430", "16", 2⟩, ⟨"§ 18, stk. 3", "A20150052430", "17", 0⟩, ⟨"§ 18, stk. 3", "A20150052430", "18", 0⟩, ⟨"§ 26, stk. 3", "A20150052430", "16", 0⟩, ⟨"§ 35, stk. 1", "A20150052430", "14", 0⟩, ⟨"§ 35, stk. 3", "A20150052430", "18", 2⟩, ⟨"§ 38, stk. 1", "A20150052430", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20150052430", "6", 3⟩]
def expectedExtFaults_A20150052430_0 : List ParaFault := []
theorem ext_verified_A20150052430_0 : checkExtParaRefsTo DkLaw.D.A20150052430.law extRefs_A20150052430_0 = expectedExtFaults_A20150052430_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 27, stk. 4", "A20260094029", "10", 0⟩, ⟨"§ 27, stk. 4", "A20260094029", "11", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.B20150115105
