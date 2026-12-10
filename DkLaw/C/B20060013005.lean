import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20170051129

namespace DkLaw.C.B20060013005
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20170051029", "6", 3⟩, ⟨"§ 3, stk. 5", "A20170051029", "12", 2⟩, ⟨"§ 3, stk. 5", "A20170051029", "24", 5⟩, ⟨"§ 6, stk. 4", "A20170051029", "6", 3⟩, ⟨"§ 6, stk. 4", "A20170051029", "12", 2⟩, ⟨"§ 6, stk. 4", "A20170051029", "24", 5⟩, ⟨"§ 6, stk. 5", "A20170051029", "6", 6⟩, ⟨"§ 6, stk. 5", "A20170051029", "12", 1⟩, ⟨"§ 6, stk. 5", "A20170051029", "24", 6⟩, ⟨"§ 8", "A20170051029", "16 a", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20170051129", "12", 0⟩, ⟨"§ 9, stk. 1", "A20170051129", "12", 0⟩, ⟨"§ 9, stk. 2", "A20170051129", "12", 0⟩, ⟨"§ 16, stk. 1", "A20170051129", "12", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B20060013005
