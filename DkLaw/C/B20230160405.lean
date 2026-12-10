import DkLaw.Basic
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20230160405
open DkLaw

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240105029", "4", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260011829", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "70 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20230160405
