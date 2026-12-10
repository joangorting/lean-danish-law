import DkLaw.Basic
import DkLaw.D.A20170051129
import DkLaw.D.A20240124329
import DkLaw.D.A20260097029

namespace DkLaw.C.A20170051029
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20170051129", "32", 0⟩, ⟨"§ 5, stk. 1", "A20170051129", "45", 0⟩, ⟨"§ 5, stk. 1", "A20170051129", "47", 0⟩, ⟨"§ 6, stk. 7", "A20170051129", "29", 0⟩, ⟨"§ 6, stk. 9", "A20170051129", "45", 0⟩, ⟨"§ 6, stk. 9", "A20170051129", "47", 0⟩, ⟨"§ 16 a, stk. 1", "A20170051129", "33 a", 1⟩, ⟨"§ 16 c, stk. 1", "A20170051129", "33 a", 2⟩, ⟨"§ 17, stk. 2", "A20170051129", "29", 0⟩, ⟨"§ 19, stk. 1", "A20170051129", "58 c", 0⟩, ⟨"§ 27 a", "A20170051129", "32", 0⟩, ⟨"§ 27 a", "A20170051129", "59", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3", "A20240124329", "1 a", 0⟩, ⟨"§ 6, stk. 6", "A20240124329", "1 a", 0⟩, ⟨"§ 7, stk. 1", "A20240124329", "1 a", 0⟩, ⟨"§ 7, stk. 3", "A20240124329", "1 a", 0⟩, ⟨"§ 9, stk. 1", "A20240124329", "1 a", 0⟩, ⟨"§ 16 b, stk. 1", "A20240124329", "1 a", 0⟩, ⟨"§ 16 b, stk. 2", "A20240124329", "1 a", 0⟩, ⟨"§ 24, stk. 3", "A20240124329", "1 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260097029", "1 a", 0⟩, ⟨"§ 6, stk. 4", "A20260097029", "1 a", 0⟩, ⟨"§ 6, stk. 5", "A20260097029", "19", 0⟩, ⟨"§ 6, stk. 5", "A20260097029", "28", 0⟩, ⟨"§ 6, stk. 5", "A20260097029", "31", 0⟩, ⟨"§ 6, stk. 6", "A20260097029", "1 a", 0⟩, ⟨"§ 12, stk. 2", "A20260097029", "1 a", 0⟩, ⟨"§ 24, stk. 3", "A20260097029", "1 a", 0⟩, ⟨"§ 24, stk. 5", "A20260097029", "1 a", 0⟩, ⟨"§ 24, stk. 6", "A20260097029", "1 a", 0⟩, ⟨"§ 36, stk. 2", "A20260097029", "7", 1⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := [⟨"§ 6, stk. 5", "A20260097029 § 28", "repealed_para"⟩]
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20170051029
