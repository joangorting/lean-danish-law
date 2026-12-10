import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260043229

namespace DkLaw.C.A20190073529
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250033129", "226", 0⟩, ⟨"§ 15, stk. 2", "A20250033129", "226", 0⟩, ⟨"§ 15, stk. 2", "A20250033129", "229", 0⟩, ⟨"§ 15, stk. 3", "A20250033129", "226", 0⟩, ⟨"§ 15, stk. 3", "A20250033129", "229", 0⟩, ⟨"§ 17 d, stk. 2", "A20250033129", "17", 1⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20260043229", "204", 0⟩, ⟨"§ 19, stk. 2", "A20260043229", "204", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20190073529
