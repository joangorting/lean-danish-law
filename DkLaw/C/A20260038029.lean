import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260038129

namespace DkLaw.C.A20260038029
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260036629", "30", 8⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260038129", "19 c", 2⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.A20260038029
