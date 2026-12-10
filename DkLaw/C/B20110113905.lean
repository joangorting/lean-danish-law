import DkLaw.Basic
import DkLaw.D.A20180157529
import DkLaw.D.A20200120929
import DkLaw.D.A20240020929
import DkLaw.D.A20250150029

namespace DkLaw.C.B20110113905
open DkLaw

def extRefs_A20180157529_0 : List ExtParaRef := [⟨"§ 3", "A20180157529", "5", 0⟩]
def expectedExtFaults_A20180157529_0 : List ParaFault := []
theorem ext_verified_A20180157529_0 : checkExtParaRefsTo DkLaw.D.A20180157529.law extRefs_A20180157529_0 = expectedExtFaults_A20180157529_0 := by decide +kernel

def extRefs_A20200120929_0 : List ExtParaRef := [⟨"§ 3", "A20200120929", "19", 0⟩, ⟨"§ 4, stk. 1", "A20200120929", "13", 0⟩]
def expectedExtFaults_A20200120929_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20200120929 § 13", "repealed_para"⟩]
theorem ext_verified_A20200120929_0 : checkExtParaRefsTo DkLaw.D.A20200120929.law extRefs_A20200120929_0 = expectedExtFaults_A20200120929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240020929", "13", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250150029", "8 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20110113905
