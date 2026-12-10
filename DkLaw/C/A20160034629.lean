import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229

namespace DkLaw.C.A20160034629
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250033129", "371", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260040229", "135", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20160034629
