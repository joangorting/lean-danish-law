import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230166405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122129", "66", 14⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260020629", "35", 1⟩, ⟨"§ 1, stk. 5", "A20260020629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20260020629", "45", 14⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260097629", "15", 1⟩, ⟨"§ 1, stk. 2", "A20260097629", "15", 2⟩, ⟨"§ 1, stk. 3", "A20260097629", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "17", 8⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230166405
