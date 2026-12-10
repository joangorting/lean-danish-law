import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230144605
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1", "A20240028029", "123", 0⟩, ⟨"§ 1", "A20240028029", "126", 0⟩, ⟨"§ 1", "A20240028029", "136", 0⟩, ⟨"§ 2", "A20240028029", "138 b", 0⟩, ⟨"§ 2", "A20240028029", "137", 0⟩, ⟨"§ 6, stk. 3", "A20240028029", "138 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "141 a", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230144605
