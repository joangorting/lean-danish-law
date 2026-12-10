import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20190078029
import DkLaw.D.A20190078629

namespace DkLaw.C.B20140027105
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20190077929", "4", 0⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20190078029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20190078029", "3", 0⟩, ⟨"§ 3, stk. 2", "A20190078029", "4", 0⟩]
def expectedExtFaults_A20190078029_0 : List ParaFault := []
theorem ext_verified_A20190078029_0 : checkExtParaRefsTo DkLaw.D.A20190078029.law extRefs_A20190078029_0 = expectedExtFaults_A20190078029_0 := by decide +kernel

def extRefs_A20190078629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190078629", "4", 0⟩]
def expectedExtFaults_A20190078629_0 : List ParaFault := []
theorem ext_verified_A20190078629_0 : checkExtParaRefsTo DkLaw.D.A20190078629.law extRefs_A20190078629_0 = expectedExtFaults_A20190078629_0 := by decide +kernel

end DkLaw.C.B20140027105
