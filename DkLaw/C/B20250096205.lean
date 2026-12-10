import DkLaw.Basic
import DkLaw.D.A20210134729
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250096205
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210134729", "54", 3⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20260043229", "207", 0⟩, ⟨"§ 10, stk. 3", "A20260043229", "213", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250096205
