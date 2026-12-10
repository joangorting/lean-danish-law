import DkLaw.Basic
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20220000305
open DkLaw

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240105029", "25", 0⟩, ⟨"§ 1, stk. 1", "A20240105029", "86", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260011829", "3", 0⟩, ⟨"§ 1, stk. 1", "A20260011829", "92 a", 2⟩, ⟨"§ 10, stk. 1", "A20260011829", "92 c", 1⟩, ⟨"§ 10, stk. 2", "A20260011829", "92 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 c", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20220000305
