import DkLaw.Basic
import DkLaw.D.A20160032130
import DkLaw.D.A20240020929

namespace DkLaw.C.B20250155105
open DkLaw

def extRefs_A20160032130_0 : List ExtParaRef := [⟨"§ 1", "A20160032130", "35 a", 0⟩, ⟨"§ 3, stk. 1", "A20160032130", "35 a", 2⟩, ⟨"§ 4, stk. 3", "A20160032130", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20160032130", "35 a", 4⟩]
def expectedExtFaults_A20160032130_0 : List ParaFault := [⟨"§ 1", "A20160032130 § 35 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20160032130 § 35 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20160032130 § 35 a", "missing_para"⟩]
theorem ext_verified_A20160032130_0 : checkExtParaRefsTo DkLaw.D.A20160032130.law extRefs_A20160032130_0 = expectedExtFaults_A20160032130_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240020929", "4 d", 0⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20240020929 § 4 d", "missing_para"⟩]
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

end DkLaw.C.B20250155105
