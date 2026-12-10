import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20230069029
import DkLaw.D.A20240092729

namespace DkLaw.C.B20230079205
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20170012629", "7", 1⟩, ⟨"§ 2, stk. 6", "A20170012629", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "31", 3⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069029", "35", 3⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "62", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20230079205
