import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240115029

namespace DkLaw.C.B20080059005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20140043329", "1", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240115029", "11 c", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20080059005
