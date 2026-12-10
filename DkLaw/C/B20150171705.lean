import DkLaw.Basic
import DkLaw.D.A20150099430
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20150171705
open DkLaw

def extRefs_A20150099430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150099430", "30", 11⟩]
def expectedExtFaults_A20150099430_0 : List ParaFault := []
theorem ext_verified_A20150099430_0 : checkExtParaRefsTo DkLaw.D.A20150099430.law extRefs_A20150099430_0 = expectedExtFaults_A20150099430_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "109", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260080829", "82 a", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "52 o", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260080829 § 82 a", "repealed_para"⟩, ⟨"§ 1, stk. 2", "A20260080829 § 52 o", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20150171705
