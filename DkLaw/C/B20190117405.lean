import DkLaw.Basic
import DkLaw.D.A20200010829
import DkLaw.D.A20260068029
import DkLaw.D.A20260080829
import DkLaw.D.A20260095329

namespace DkLaw.C.B20190117405
open DkLaw

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200010829", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20200010829", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20200010829", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20200010829", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20200010829", "14 a", 5⟩, ⟨"Indledning (hjemmel)", "A20200010829", "16 a", 4⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 35, stk. 2", "A20260068029", "50 a", 0⟩, ⟨"§ 35, stk. 2", "A20260068029", "63", 2⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"§ 35, stk. 2", "A20260068029 § 50 a", "repealed_para"⟩, ⟨"§ 35, stk. 2", "A20260068029 § 63", "repealed_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 31", "A20260080829", "62 a", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 21, stk. 4", "A20260095329", "14 a", 3⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20190117405
