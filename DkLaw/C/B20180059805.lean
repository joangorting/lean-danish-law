import DkLaw.Basic
import DkLaw.D.A20150187130
import DkLaw.D.B20170160805

namespace DkLaw.C.B20180059805
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20150187130", "12", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_B20170160805_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "B20170160805", "11", 0⟩, ⟨"§ 12, stk. 1", "B20170160805", "11", 0⟩]
def expectedExtFaults_B20170160805_0 : List ParaFault := []
theorem ext_verified_B20170160805_0 : checkExtParaRefsTo DkLaw.D.B20170160805.law extRefs_B20170160805_0 = expectedExtFaults_B20170160805_0 := by decide +kernel

end DkLaw.C.B20180059805
