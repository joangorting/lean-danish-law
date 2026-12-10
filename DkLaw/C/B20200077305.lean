import DkLaw.Basic
import DkLaw.D.A20240005329
import DkLaw.D.B20090083405

namespace DkLaw.C.B20200077305
open DkLaw

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240005329", "14", 0⟩, ⟨"§ 1, stk. 1", "A20240005329", "15", 0⟩, ⟨"§ 1, stk. 1", "A20240005329", "16", 1⟩, ⟨"§ 2, stk. 1", "A20240005329", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20240005329", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20240005329", "23", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_B20090083405_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "B20090083405", "40", 0⟩]
def expectedExtFaults_B20090083405_0 : List ParaFault := []
theorem ext_verified_B20090083405_0 : checkExtParaRefsTo DkLaw.D.B20090083405.law extRefs_B20090083405_0 = expectedExtFaults_B20090083405_0 := by decide +kernel

end DkLaw.C.B20200077305
