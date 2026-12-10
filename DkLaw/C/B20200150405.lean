import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20200150405
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260043229", "361", 7⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2", "A20260046829", "3", 1⟩, ⟨"§ 2", "A20260046829", "3", 8⟩, ⟨"§ 4, stk. 1", "A20260046829", "62", 0⟩, ⟨"§ 4, stk. 2", "A20260046829", "109", 1⟩, ⟨"§ 4, stk. 3", "A20260046829", "130", 3⟩, ⟨"§ 8", "A20260046829", "50", 0⟩, ⟨"§ 8", "A20260046829", "51", 1⟩, ⟨"§ 8", "A20260046829", "52", 0⟩, ⟨"§ 12, stk. 1", "A20260046829", "130", 3⟩, ⟨"Indledning (hjemmel)", "A20260046829", "110", 0⟩, ⟨"Indledning (hjemmel)", "A20260046829", "130", 5⟩, ⟨"Indledning (hjemmel)", "A20260046829", "190", 5⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20200150405
