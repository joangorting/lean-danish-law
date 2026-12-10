import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20240039929

namespace DkLaw.C.B20120035005
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20060066729", "1", 1⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20240039929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039929", "1 a", 0⟩]
def expectedExtFaults_A20240039929_0 : List ParaFault := []
theorem ext_verified_A20240039929_0 : checkExtParaRefsTo DkLaw.D.A20240039929.law extRefs_A20240039929_0 = expectedExtFaults_A20240039929_0 := by decide +kernel

end DkLaw.C.B20120035005
