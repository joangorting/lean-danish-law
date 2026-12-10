import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260063929

namespace DkLaw.C.A20190065829
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20260043229", "204", 1⟩, ⟨"§ 17, stk. 2", "A20260043229", "204", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260063929", "21", 3⟩, ⟨"§ 13, stk. 2", "A20260063929", "21", 3⟩, ⟨"§ 13, stk. 3", "A20260063929", "21", 3⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.A20190065829
