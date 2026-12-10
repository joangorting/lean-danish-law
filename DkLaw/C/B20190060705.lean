import DkLaw.Basic
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129
import DkLaw.D.A20260044029

namespace DkLaw.C.B20190060705
open DkLaw

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250104629", "5 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250104629", "5 a", 5⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260038129", "49", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044029", "18", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20190060705
