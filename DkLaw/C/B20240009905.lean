import DkLaw.Basic
import DkLaw.D.A20250053729
import DkLaw.D.A20250125429
import DkLaw.D.A20260011829
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.B20240009905
open DkLaw

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250053729", "11", 0⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250125429", "1", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20260011829", "92", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "88 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 14⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260020729", "5", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 9, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 9, stk. 1", "A20260064129", "192", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 9, stk. 1", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20240009905
