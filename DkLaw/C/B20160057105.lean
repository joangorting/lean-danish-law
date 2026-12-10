import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20160057105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"§ 1", "A20260043229", "170", 3⟩, ⟨"§ 1", "A20260043229", "174", 2⟩, ⟨"§ 1", "A20260043229", "174", 3⟩, ⟨"§ 6, stk. 1", "A20260043229", "126 a", 2⟩, ⟨"§ 6, stk. 1", "A20260043229", "126 a", 3⟩, ⟨"§ 6, stk. 1", "A20260043229", "126 a", 5⟩, ⟨"§ 6, stk. 1", "A20260043229", "126 a", 7⟩, ⟨"§ 6, stk. 1", "A20260043229", "126 a", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "10 a", 0⟩, ⟨"§ 6, stk. 9", "A20260043229", "174", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "143", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1", "A20260046829", "11", 0⟩, ⟨"§ 6, stk. 2", "A20260046829", "11", 0⟩, ⟨"§ 6, stk. 2", "A20260046829", "16", 5⟩, ⟨"§ 6, stk. 3", "A20260046829", "16", 1⟩, ⟨"§ 6, stk. 3", "A20260046829", "16", 2⟩, ⟨"§ 6, stk. 3", "A20260046829", "16", 3⟩, ⟨"§ 6, stk. 3", "A20260046829", "16", 4⟩, ⟨"§ 6, stk. 3", "A20260046829", "16", 5⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20160057105
