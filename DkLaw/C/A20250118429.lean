import DkLaw.Basic
import DkLaw.D.A20170166630
import DkLaw.D.A20210185329

namespace DkLaw.C.A20250118429
open DkLaw

def extRefs_A20170166630_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20170166630", "3", 0⟩]
def expectedExtFaults_A20170166630_0 : List ParaFault := []
theorem ext_verified_A20170166630_0 : checkExtParaRefsTo DkLaw.D.A20170166630.law extRefs_A20170166630_0 = expectedExtFaults_A20170166630_0 := by decide +kernel

def extRefs_A20210185329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210185329", "4 a", 3⟩]
def expectedExtFaults_A20210185329_0 : List ParaFault := []
theorem ext_verified_A20210185329_0 : checkExtParaRefsTo DkLaw.D.A20210185329.law extRefs_A20210185329_0 = expectedExtFaults_A20210185329_0 := by decide +kernel

end DkLaw.C.A20250118429
