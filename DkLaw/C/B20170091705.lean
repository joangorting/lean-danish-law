import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.B20240076005

namespace DkLaw.C.B20170091705
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "9", 1⟩, ⟨"§ 1, stk. 1", "A20260043229", "30", 0⟩, ⟨"§ 1, stk. 1", "A20260043229", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260043229 § 9", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20240076005_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "B20240076005", "2", 9⟩]
def expectedExtFaults_B20240076005_0 : List ParaFault := [⟨"§ 3, stk. 2", "B20240076005 § 2, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_B20240076005_0 : checkExtParaRefsTo DkLaw.D.B20240076005.law extRefs_B20240076005_0 = expectedExtFaults_B20240076005_0 := by decide +kernel

end DkLaw.C.B20170091705
