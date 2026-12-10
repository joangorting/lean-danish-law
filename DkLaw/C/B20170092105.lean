import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20170092105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "9", 1⟩, ⟨"§ 8", "A20260043229", "72", 0⟩, ⟨"§ 9, stk. 2", "A20260043229", "72", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "72", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260043229 § 9", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260043229 § 72, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 8", "A20260046429", "196", 2⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20170092105
