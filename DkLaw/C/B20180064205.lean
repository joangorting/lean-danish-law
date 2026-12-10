import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260046329

namespace DkLaw.C.B20180064205
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20250033129", "167", 1⟩, ⟨"§ 11, stk. 2", "A20250033129", "167", 2⟩, ⟨"§ 11, stk. 2", "A20250033129", "167", 3⟩, ⟨"§ 11, stk. 2", "A20250033129", "168", 0⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 2⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 3⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 4⟩, ⟨"§ 11, stk. 5", "A20250033129", "169", 5⟩, ⟨"§ 11, stk. 5", "A20250033129", "170", 0⟩, ⟨"§ 11, stk. 5", "A20250033129", "171", 0⟩, ⟨"§ 11, stk. 6", "A20250033129", "172", 0⟩, ⟨"§ 11, stk. 6", "A20250033129", "177", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 2", "A20260046329", "12", 0⟩, ⟨"§ 2", "A20260046329", "32", 2⟩, ⟨"§ 2", "A20260046329", "32", 4⟩, ⟨"§ 3", "A20260046329", "31", 2⟩, ⟨"§ 5, stk. 1", "A20260046329", "18", 0⟩, ⟨"§ 6", "A20260046329", "18", 0⟩, ⟨"§ 10", "A20260046329", "33", 1⟩, ⟨"§ 10", "A20260046329", "33", 2⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20180064205
