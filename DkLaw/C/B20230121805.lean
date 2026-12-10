import DkLaw.Basic
import DkLaw.D.A20230101029
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20230121805
open DkLaw

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20230101029", "6", 1⟩, ⟨"§ 12, stk. 1", "A20230101029", "6", 2⟩, ⟨"§ 12, stk. 1", "A20230101029", "6", 4⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240028029", "182", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080829", "91", 11⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 b", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20230121805
