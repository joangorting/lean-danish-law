import DkLaw.Basic
import DkLaw.D.A20210115730

namespace DkLaw.C.B20210197405
open DkLaw

def extRefs_A20210115730_0 : List ExtParaRef := [⟨"§ 1", "A20210115730", "5", 0⟩, ⟨"§ 2, stk. 1", "A20210115730", "1", 1⟩, ⟨"§ 2, stk. 2", "A20210115730", "1", 1⟩, ⟨"§ 4, stk. 1", "A20210115730", "3", 0⟩, ⟨"§ 4, stk. 2", "A20210115730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20210115730", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20210115730", "21", 0⟩]
def expectedExtFaults_A20210115730_0 : List ParaFault := []
theorem ext_verified_A20210115730_0 : checkExtParaRefsTo DkLaw.D.A20210115730.law extRefs_A20210115730_0 = expectedExtFaults_A20210115730_0 := by decide +kernel

end DkLaw.C.B20210197405
