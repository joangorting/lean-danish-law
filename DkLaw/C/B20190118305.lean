import DkLaw.Basic
import DkLaw.D.A20200010829
import DkLaw.D.A20240028029
import DkLaw.D.A20250122129
import DkLaw.D.B20230121605

namespace DkLaw.C.B20190118305
open DkLaw

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20200010829", "17 a", 0⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240028029", "204", 1⟩, ⟨"§ 2, stk. 2", "A20240028029", "204", 3⟩, ⟨"§ 5, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 6", "A20240028029", "6", 0⟩, ⟨"§ 7", "A20240028029", "30", 0⟩, ⟨"§ 11, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 11, stk. 2", "A20240028029", "6", 0⟩, ⟨"§ 11, stk. 3", "A20240028029", "6", 0⟩, ⟨"§ 16, stk. 3", "A20240028029", "204", 0⟩, ⟨"§ 16, stk. 3", "A20240028029", "205", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20250122129", "77", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 3", "B20230121605", "32", 0⟩, ⟨"§ 3", "B20230121605", "49", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

end DkLaw.C.B20190118305
