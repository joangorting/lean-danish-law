import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20050086805
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 17, stk. 4", "A20260001329", "42", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 28", "A20260064129", "140", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 28", "A20260064129 § 140", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 28", "A20260068029", "9 c", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20050086805
